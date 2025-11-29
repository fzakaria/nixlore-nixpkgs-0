From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusthound-ce: init at 2.4.4
Date: Sat, 29 Nov 2025 15:40:40 +0000
Message-ID: <465538.r3520739515@nixpkgs.nixlore.dev>
In-Reply-To: <465538@nixpkgs.nixlore.dev>
References: <465538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465538#pullrequestreview-3520739515
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for filing the upstream issue to add version tags! In the meantime we could get the src from crates.io instead, so we don't have to manually figure out the relevant commit. This would also allow us to add the `versionCheckHook` and a `passthru.updateScript` for automatic updates without having to wait for upstream to add tags first.
