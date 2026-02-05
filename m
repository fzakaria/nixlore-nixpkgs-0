From: "BadMomber" <BadMomber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Thu, 05 Feb 2026 09:34:30 +0000
Message-ID: <473262.rc2767985760@nixpkgs.nixlore.dev>
In-Reply-To: <473262.rc2766648963@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.rc2766648963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2767985760
X-GitHub-Login: BadMomber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Database for event sourcing";
> +    homepage = "https://eventsourcingdb.io/";
> +    changelog = "https://docs.eventsourcingdb.io/about-eventsourcingdb/changelog";

Yeah, but for the moment there is not better way. And there's no way for me to change that.
