From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slidev: init at 52.6.0
Date: Mon, 17 Nov 2025 10:47:13 +0000
Message-ID: <456233.c3541118147@nixpkgs.nixlore.dev>
In-Reply-To: <456233@nixpkgs.nixlore.dev>
References: <456233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456233#issuecomment-3541118147
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
            # Copy default template
            cp -r packages/slidev/template.md $out/lib/node_modules/@slidev/cli/
```

in installPhase is doing the trick
