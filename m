From: "cvcore" <cvcore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlp: explicitly set wantedBy for tlp-pd
Date: Thu, 08 Jan 2026 18:23:36 +0000
Message-ID: <477860.c3725102893@nixpkgs.nixlore.dev>
In-Reply-To: <477860@nixpkgs.nixlore.dev>
References: <477860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477860#issuecomment-3725102893
X-GitHub-Login: cvcore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I tested again by power cycling the machine without `tlp-pd.service` enabled for systemctl and can confirm the service running.

The only thing that might be confusing is the error message from `tlp-stats`.

For this reason I still believe this PR is helpful and can save others from inspecting this until #81138 is fixed.
