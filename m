From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nvidia driver backports [buildregression fix] [release-25.05]
Date: Fri, 10 Oct 2025 16:31:10 +0000
Message-ID: <447560.c3391077873@nixpkgs.nixlore.dev>
In-Reply-To: <447560@nixpkgs.nixlore.dev>
References: <447560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447560#issuecomment-3391077873
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably `latest` should always be backported but production probably not (when the driver line of production diverges, that is; minor and patch updates to the same driver line should of course be backported).
