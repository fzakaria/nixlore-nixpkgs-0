From: "Alexey-T" <Alexey-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cudatext:_1.202.1_=E2=86=92_1.234.4.0?=
Date: Tue, 09 Jun 2026 17:08:20 +0000
Message-ID: <508925.c4662124682@nixpkgs.nixlore.dev>
In-Reply-To: <508925@nixpkgs.nixlore.dev>
References: <508925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508925#issuecomment-4662124682
X-GitHub-Login: Alexey-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > cudatext-x86_64-linux works fine.
> 
> I have no idea how to fix, @Alexey-T could you please take a look?

This is not issue of the app, this is issue of Lazarus gtk2 or gtk3 widgets. Which widgetd did you set? Firsr, update your lazarus to the last Git main. If it didnot help, do this: write the primitive app with one window and one button, button must run the TSaveDialog. Set the gtkX widgets for that demo. 

I will write this demo for you and give you the src if needed. 

If bug visible in that demo, report it to lazarus bugtracker on Gitlab.
