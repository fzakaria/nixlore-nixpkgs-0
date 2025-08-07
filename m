From: "hgl" <hgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: make withPlugins support replacements
Date: Thu, 07 Aug 2025 12:05:26 +0000
Message-ID: <430941.c3163911103@nixpkgs.nixlore.dev>
In-Reply-To: <430941@nixpkgs.nixlore.dev>
References: <430941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430941#issuecomment-3163911103
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will do. Not questioning you, simply curious, since the only code that calls this file is this code in `default.nix`:

```
withPlugins = callPackage ./plugins.nix { inherit caddy; };
```

How does lifting `doInstallCheck` improves the error message? and for what error?
