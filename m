From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/vm: fix unpopulated `debsGrouped` after structuredAttrs refactor
Date: Thu, 21 May 2026 06:57:08 +0000
Message-ID: <522322.c4505557094@nixpkgs.nixlore.dev>
In-Reply-To: <522322@nixpkgs.nixlore.dev>
References: <522322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522322#issuecomment-4505557094
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that is about what I originally intended (in the previous PR). It could even be simplified to 

```
# Elements can contain multiple debs, separated by spaces,
# but it's still a flat array that is available in the shell
debsGrouped = map toString debs;
```

What do you think? I'm fine to merge this either way.
