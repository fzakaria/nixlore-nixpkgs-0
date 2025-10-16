From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] beets{,Packages}: rewrite / reform
Date: Thu, 16 Oct 2025 22:10:59 +0000
Message-ID: <452540.rc2437583212@nixpkgs.nixlore.dev>
In-Reply-To: <452540.patch.a1e0137d061d@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev> <452540.patch.a1e0137d061d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540#discussion_r2437583212
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -0,0 +1,512 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Music tagger and library organizer";
> +    homepage = "https://beets.io";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      aszlig

I think you can probably remove me from maintainers, because apart from reviewing I don't think I'll have time to work on it or even maintain it properly.
