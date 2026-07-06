From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver: unable to resume from suspend
Date: Mon, 06 Jul 2026 20:39:05 +0000
Message-ID: <539036.c4897408392@nixpkgs.nixlore.dev>
In-Reply-To: <539036@nixpkgs.nixlore.dev>
References: <539036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539036#issuecomment-4897408392
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That appears to refer to `powerManagement.finegrained`. Disabling `powerManagement` disables much of the suspend/resume features of the nvidia driver. So that could very well explain the error you're seeing after resume.

But since you're able to confirm its fixed with newer (/older) drivers, this issue appears to be resolved.
