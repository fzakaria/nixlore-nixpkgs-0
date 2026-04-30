From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: properly capture kodi.packages to allow for kodi.packages overrides
Date: Thu, 30 Apr 2026 09:06:59 +0000
Message-ID: <514362.r4203775950@nixpkgs.nixlore.dev>
In-Reply-To: <514362@nixpkgs.nixlore.dev>
References: <514362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514362#pullrequestreview-4203775950
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current commit message is a bit verbose, please use something succinct and descriptive, e.g.,:

```
kodi: use passthru packages in withPackages

The wrapper previously constructed its own kodiPackages set instead of using
the package set exposed through kodi.passthru.packages.

As a result, overriding kodi.packages did not affect kodi.withPackages. This 
change package overrides such that they are observed by both addon 
selection and wrapper path construction.
```
