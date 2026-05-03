From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.21.1 -> 0.22.1
Date: Sun, 03 May 2026 15:33:05 +0000
Message-ID: <515791.c4366523428@nixpkgs.nixlore.dev>
In-Reply-To: <515791@nixpkgs.nixlore.dev>
References: <515791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515791#issuecomment-4366523428
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get that on my system. If you are using ollama deployed via NixOS, have you made sure it point to a nixpkgs that include this commit?

If you test it with "nix run" or the like, you will need to run "sudo systemctl stop ollama" then on another terminal run "ollama serve" with this update ollama version.

(or update the nixpkgs used by your NixOS to the latest Git and then switch to it)

3 mai 2026 17:28:14 mikiadev ***@***.***>:

> 
>      [Image]*mikiadev* left a comment (NixOS/nixpkgs#515791)[https://github.com/NixOS/nixpkgs/pull/515791#issuecomment-4366512043]
>     
> 
> Server version is still 0.21.1.
> 
> $ ollama --version
> ollama version is 0.21.1
> Warning: client version is 0.22.1
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/515791#issuecomment-4366512043], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AFMKJZDZW3DTEFC4IN6QMIL4Y5QP7AVCNFSM6AAAAACYOFCSVKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DGNRWGUYTEMBUGM].
> Triage notifications on the go with GitHub Mobile for iOS[https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675] or Android[https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub].
> You are receiving this because you modified the open/close state.
>
