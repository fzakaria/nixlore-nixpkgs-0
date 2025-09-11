From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: add amaanq as maintainer
Date: Thu, 11 Sep 2025 21:22:27 +0000
Message-ID: <441877.rc2342368859@nixpkgs.nixlore.dev>
In-Reply-To: <441877.patch.80743f96d91c@nixpkgs.nixlore.dev>
References: <441877@nixpkgs.nixlore.dev> <441877.patch.80743f96d91c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441877#discussion_r2342368859
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1341,6 +1341,13 @@
>      githubId = 373;
>      name = "Alexandre Girard Davila";
>    };
> +  amaanq = {
> +    email = "contact@amaanq.com";
> +    github = "amaanq";
> +    githubId = 29718261;

Validated that this matches the other metadata

```
$ gh api /user/29718261
{
  "login": "amaanq",
  "id": 29718261,
  "node_id": "MDQ6VXNlcjI5NzE4MjYx",
  "avatar_url": "https://avatars.githubusercontent.com/u/29718261?v=4",
  "gravatar_id": "",
  "url": "https://api.github.com/users/amaanq",
  "html_url": "https://github.com/amaanq",
  "followers_url": "https://api.github.com/users/amaanq/followers",
  "following_url": "https://api.github.com/users/amaanq/following{/other_user}",
  "gists_url": "https://api.github.com/users/amaanq/gists{/gist_id}",
  "starred_url": "https://api.github.com/users/amaanq/starred{/owner}{/repo}",
  "subscriptions_url": "https://api.github.com/users/amaanq/subscriptions",
  "organizations_url": "https://api.github.com/users/amaanq/orgs",
  "repos_url": "https://api.github.com/users/amaanq/repos",
  "events_url": "https://api.github.com/users/amaanq/events{/privacy}",
  "received_events_url": "https://api.github.com/users/amaanq/received_events",
  "type": "User",
  "user_view_type": "public",
  "site_admin": false,
  "name": "Amaan Qureshi",
  "company": null,
  "blog": "",
  "location": "New York, NY",
  "email": "contact@amaanq.com",
  "hireable": null,
  "bio": "23 || Tree-Sitter >",
  "twitter_username": null,
  "public_repos": 200,
  "public_gists": 5,
  "followers": 275,
  "following": 42,
  "created_at": "2017-06-26T23:15:53Z",
  "updated_at": "2025-09-11T05:10:52Z"
}
```
