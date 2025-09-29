From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/README: mention GitHub team creation
Date: Mon, 29 Sep 2025 13:00:56 +0000
Message-ID: <446969.rc2387875750@nixpkgs.nixlore.dev>
In-Reply-To: <446969.patch.b1bd3ce94dc7@nixpkgs.nixlore.dev>
References: <446969@nixpkgs.nixlore.dev> <446969.patch.b1bd3ce94dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446969#discussion_r2387875750
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -157,6 +157,9 @@ If the team lists no specific membership policy, feel free to merge changes to t
>  
>  *Important:* If a team says it is a closed group, do not merge additions to the team without an approval by at least one existing member.
>  
> +A corresponding GitHub team can be created by any org member.
> +When creating the team it should be created with the `nixpkgs-maintainers` team as parent.
> +Once approved, the team will have the right privileges to be pinged and requested for review in Nixpkgs.

Let's add one line about how the team ought to be named. I would like something like this:

> The team name should be as short as possible; usually this is the name of the upstream project or endeavor that gathers the team together.
> Because it's nested under the maintainers group, no `-maintainers` suffix is needed.
