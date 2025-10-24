From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple-sdk: clean up and improve compatibility with Swift
Date: Fri, 24 Oct 2025 08:23:42 +0000
Message-ID: <445094.c3441769927@nixpkgs.nixlore.dev>
In-Reply-To: <445094@nixpkgs.nixlore.dev>
References: <445094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445094#issuecomment-3441769927
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is causing `xcrun` to now print

```
warning: unhandled Platform key FamilyDisplayName
```
