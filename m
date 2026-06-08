From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cudatext:_1.202.1_=E2=86=92_1.234.4.0?=
Date: Mon, 08 Jun 2026 20:58:15 +0000
Message-ID: <508925.c4653482935@nixpkgs.nixlore.dev>
In-Reply-To: <508925@nixpkgs.nixlore.dev>
References: <508925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508925#issuecomment-4653482935
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran /nix/store/sg29rnz8qsnvxkca1snvknbflm49bmh1-cudatext-1.234.3.1/bin/cudatext and I get the following when trying to open a file: (cudatext:44113): Gdk-CRITICAL **: 16:21:34.298: gdk_pixbuf_get_from_surface: assertion 'width > 0 && height > 0' failed
> 
> (cudatext:44113): Gdk-CRITICAL **: 16:21:46.330: gdk_pixbuf_get_from_surface: assertion 'width > 0 && height > 0' failed
> 
> (cudatext:44113): GLib-GIO-ERROR **: 16:21:48.832: Settings schema 'org.gtk.Settings.FileChooser' is not installed Aborted (core dumped) /nix/store/sg29rnz8qsnvxkca1snvknbflm49bmh1-cudatext-1.234.3.1/bin/cudatext
> 
> I running 26.05pre1003640.299164534138 (Yarara) x86 kernel 6.18.32

Fixed, try again.
