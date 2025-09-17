From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test `nixosTests.podman`: sleep: command not found
Date: Wed, 17 Sep 2025 22:34:48 +0000
Message-ID: <443423.c3304754109@nixpkgs.nixlore.dev>
In-Reply-To: <443423@nixpkgs.nixlore.dev>
References: <443423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443423#issuecomment-3304754109
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose I can, but I don't use podman. I just noticed your issue and got curious.

I then took the liberty to create the PR. 

NB: the fix changes the spam message to 
```
 bash[1647]: inactive
```

But ... this is now systemd-internal territory. 🤷 Due to the `sleep`, it at least does not spam as much.
