From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/github-teams.json: Automated sync
Date: Tue, 28 Oct 2025 15:45:05 +0000
Message-ID: <456477.rc2470081842@nixpkgs.nixlore.dev>
In-Reply-To: <456477.patch.1bf1e79f7dca@nixpkgs.nixlore.dev>
References: <456477@nixpkgs.nixlore.dev> <456477.patch.1bf1e79f7dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456477#discussion_r2470081842
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -912,17 +911,6 @@
>      },
>      "name": "SDL"
>    },
> -  "security": {

This is interesting. It looks like the token in CI doesn't see this team as having access to Nixpkgs. It's indeed not a collaborator, but has organisation-based access:

https://github.com/user-attachments/assets/8258a242-d30b-4cea-a8ba-637fa025d282

I think we can just ignore this for now, as the team doesn't have a corresponding `lib.teams` anyways.
