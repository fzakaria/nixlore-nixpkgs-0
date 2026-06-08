From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/aria2: Allow openPorts to be used even when service disabled
Date: Mon, 08 Jun 2026 19:19:56 +0000
Message-ID: <439746.c4652593184@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746#issuecomment-4652593184
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we'll align on this. I still think openPorts should not be dependent on enable. But as you said a workaround exists.

Btw, do you know what the defacto standard way for handling this is? I think when I opened this issue initially I saw some other packages where it was usable stand alone, but I'm not sure if that is still the case or even was representative or the exception.
