From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realvnc-vnc-viewer: fix src on x86_64-linux
Date: Thu, 01 Oct 2026 16:10:33 +0000
Message-ID: <567738.c5935462675@nixpkgs.nixlore.dev>
In-Reply-To: <567738@nixpkgs.nixlore.dev>
References: <567738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567738#issuecomment-5935462675
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the best way to fix it.

First, based on [this link](https://www.realvnc.com/de/upcoming-changes-to-realvnc-viewer-information-and-faqs/?lai_sr=0-4&lai_sl=l#1), realvnc-vnc-viewer has been renamed to RealVNC Connect Viewer. There is still a [download link](https://downloads.realvnc.com/download/file/realvnc-connect-viewer/RealVNC-Connect-Viewer-8.5.0-Linux-x64.rpm), but I haven't tested whether the derivation still works with it.

If you're willing to maintain the old version, which should now be called RealVNC Classic (v7) Viewer, I'm not sure if it's still downloadable. In that case, I think the old version shouldn't be maintained in nixpkgs (just a little bit weird if we using we use web.archive as source).
