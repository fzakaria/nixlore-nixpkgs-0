From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] beets{,Packages}: rewrite / reform
Date: Fri, 17 Oct 2025 06:33:42 +0000
Message-ID: <452540.rc2438550046@nixpkgs.nixlore.dev>
In-Reply-To: <452540.rc2437583212@nixpkgs.nixlore.dev>
References: <452540@nixpkgs.nixlore.dev> <452540.rc2437583212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452540#discussion_r2438550046
X-GitHub-Login: doronbehar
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

This PR should make it a bit easier to maintain, and your reviews are super useful. However for future and hopefully trivial version bumps I understand it might be a bit tedious for you.
