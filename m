From: "Safenein" <Safenein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zuban: 0.1.0 -> 0.3.0 and typeshed fix
Date: Wed, 03 Dec 2025 10:50:23 +0000
Message-ID: <464530.c3606247142@nixpkgs.nixlore.dev>
In-Reply-To: <464530@nixpkgs.nixlore.dev>
References: <464530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464530#issuecomment-3606247142
X-GitHub-Login: Safenein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mirkolenz, thanks. Your fix does work, I added it to the PR.

I don't think this is related to it, but I cannot use zuban check as follows: 
```
/path/to/zuban check ~/Repos/anyrepo
```

But the following this works:
```
cd ~/Repos/anyrepo
/path/to/zuban check
```

Do you get the same behavior?
