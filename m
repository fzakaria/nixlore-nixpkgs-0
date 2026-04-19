From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark: cannot capture usbmon interfaces
Date: Sun, 19 Apr 2026 21:12:35 +0000
Message-ID: <510465.c4276830978@nixpkgs.nixlore.dev>
In-Reply-To: <510465@nixpkgs.nixlore.dev>
References: <510465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510465#issuecomment-4276830978
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works on my machine To be clear, you have?
> 
> programs.wireshark = {
>   enable = true;
>   usbmon.enable = true;
> };

Oh I didn't realize we had an option for that. Sorry!
