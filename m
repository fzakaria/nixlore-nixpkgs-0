From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neuro-karaoke-wrapper: init at 1.8.1
Date: Thu, 22 Oct 2026 18:01:34 +0000
Message-ID: <564974.rc4351769147@nixpkgs.nixlore.dev>
In-Reply-To: <564974.patch.f8e3717f7b18@nixpkgs.nixlore.dev>
References: <564974@nixpkgs.nixlore.dev> <564974.patch.f8e3717f7b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564974#discussion_r4351769147
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix b/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix

I apologize, one more thing.

Please add structuredAttrs and strictDeps.

Like this.

```suggestion
  inherit pname version src;
  
  __structuredAttrs = true;
  strictDeps = true;

```
