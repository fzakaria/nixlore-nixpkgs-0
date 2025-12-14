From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: Don't launch after installed
Date: Sun, 14 Dec 2025 17:09:35 +0000
Message-ID: <466962.c3651686526@nixpkgs.nixlore.dev>
In-Reply-To: <466962@nixpkgs.nixlore.dev>
References: <466962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466962#issuecomment-3651686526
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `bwrap: setting up uid map: Permission denied`
> 
> Provavelmente você tem `sysctl user.max_user_namespaces=0`um problema com o Nixpkgs, o que impede o Bubblewrap de funcionar. Isso é um problema do sistema operacional, não do Nixpkgs.

Thank you for your response and for pointing out the possible issue.
I can confirm it is not configured with `0`:
```
❯ sysctl user.max_user_namespaces
user.max_user_namespaces = 23277
```
