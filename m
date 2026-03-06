From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Fri, 06 Mar 2026 20:18:43 +0000
Message-ID: <487367.c4013922958@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-4013922958
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shuuri-labs thanks for contributing this, I have been itching to re-write the `services.netbird` module since upstream included a reverse proxy feature [1].

On that note, I looked through changes and noticed you decided to keep nginx. Is there any consideration for adding a `traefik` option? Nginx does not work well with netbird reverse proxy due to lack of TLS pass through.

If there's no time, I may add this option myself at a later date once this gets merged.

[1] https://docs.netbird.io/selfhosted/migration/enable-reverse-proxy
