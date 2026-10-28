From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/systemd-lib: preserve string context in toOption
Date: Wed, 28 Oct 2026 07:30:23 +0000
Message-ID: <542140.c6463316500@nixpkgs.nixlore.dev>
In-Reply-To: <542140@nixpkgs.nixlore.dev>
References: <542140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542140#issuecomment-6463316500
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide an example where you encountered this?

sorry didn't answer you question

example we had 

 ```
     serviceConfig = {
      WorkingDirectory = projectPath;
    };
```
 
this builds locally but when copying closure via `nix copy`, `projectPath` wasnt copied because options like `WorkingDirectory` were converted using `toString`
