From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: virt-secret-init-encryption.service fails to start
Date: Thu, 05 Mar 2026 17:16:25 +0000
Message-ID: <496836.c4006491716@nixpkgs.nixlore.dev>
In-Reply-To: <496836@nixpkgs.nixlore.dev>
References: <496836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496836#issuecomment-4006491716
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you cannot assume anything under `/usr` exists. You must put a proper path there.
Not to mention, there are other things that need fixing.
