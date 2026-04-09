From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Failed to start Container Device Interface (CDI) for Nvidia generator
Date: Thu, 09 Apr 2026 15:06:18 +0000
Message-ID: <504939.c4215282627@nixpkgs.nixlore.dev>
In-Reply-To: <504939@nixpkgs.nixlore.dev>
References: <504939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504939#issuecomment-4215282627
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice, however if this could be handled without the need to reboot. If it is even possible.

Pretty much no. When you do a `switch`, applications will load the userland driver. But the kernel driver can and will only be updated on reboot. 
That's simply the situation with Nvidia drivers.
