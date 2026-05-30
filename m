From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] serena: init at 0.1.4
Date: Sat, 30 May 2026 15:20:14 +0000
Message-ID: <506300.c4583236930@nixpkgs.nixlore.dev>
In-Reply-To: <506300@nixpkgs.nixlore.dev>
References: <506300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506300#issuecomment-4583236930
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead and created an updated derivation for up-to-date Serena here: https://github.com/futile/nixos-config/blob/27b3f6bd35537cf1dbb755cef9e2547b3f4f13d1/custom-packages/serena-custom.nix

After that I noticed that Serena has its own `flake.nix` ( :upside_down_face: ), so now I'm using that instead. But the derivation I linked successfully built on my `x86_64-linux`.

Note also these additional (aka, not in this PR) changes necessary to make an additional feature work under Linux/AppIndicator trays: https://github.com/oraios/serena/pull/1531

---

Assisted-by: gpt-5.5
