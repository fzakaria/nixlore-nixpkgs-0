From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle_9: when overriding `java`, previous default JDK is still in the closure
Date: Thu, 09 Jul 2026 23:42:48 +0000
Message-ID: <539479.c4930553456@nixpkgs.nixlore.dev>
In-Reply-To: <539479@nixpkgs.nixlore.dev>
References: <539479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539479#issuecomment-4930553456
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably this line:

```nix
      passthru.jdk = defaultJava;
```

Should be `java` instead of `defaultJava`.
