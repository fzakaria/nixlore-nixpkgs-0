From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 24 Sep 2026 22:33:13 +0000
Message-ID: <510072.c5823323981@nixpkgs.nixlore.dev>
In-Reply-To: <510072@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#issuecomment-5823323981
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, junctions mean it can be used via a `pip` plugin, which is how this
package is meant to be used. There are other ways, but the intent is for
this to be used as a pip import.

I will investigate that error, and also look into the dependencies.

On 24.09.2026 14:03, Yohann Boniface wrote:
>@Sigmanificient commented on this pull request.
>
>diff lgtm, but i'm not sure how theses are supposed to be used. The repository mention that the installation is mean to be done via junction, so i'm questioning if there is a intent adding this to nixpkgs?
>
>I tried to import `buildstream_plugins_community.sources.cargo2` and got a:
>```
>ModuleNotFoundError: No module named 'buildstream'
>```
>
>Also there are some optional deps, and tests.
>```
>[project.optional-dependencies]
># Plugin specific dependencies
>anitya = ["requests"]
>pypi = [ "packaging" ]
>deb = ["arpy"]
>httpfetcher = ["requests"]
>git = ["dulwich>=0.24.0"]
>cargo2 = ["tomlkit", "dulwich>=0.24.0"]
>```
>
>
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/510072#pullrequestreview-5310198783
>You are receiving this because you were assigned.
>
>Message ID: ***@***.***>
Best wishes,
--
Dom Rodriguez
