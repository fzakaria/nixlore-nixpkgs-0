From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: remove optionalAttrs chain
Date: Mon, 27 Jul 2026 19:16:56 +0000
Message-ID: <542083.r4790657396@nixpkgs.nixlore.dev>
In-Reply-To: <542083@nixpkgs.nixlore.dev>
References: <542083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542083#pullrequestreview-4790657396
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I like the stupid dynamic attribute syntax, though I think I have a preference for 

```
${if condition-that-is-null then null else "key"} = value;
```

since that names the key closest textually to the value. Since the condition that is null is usually a positive condition, rather than a negative condition, it *also* in my view reads more nicely.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
