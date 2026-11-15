From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nuclear: 0.6.48 -> 1.39.1
Date: Sun, 15 Nov 2026 10:56:16 +0000
Message-ID: <522744.c6893284089@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744#issuecomment-6893284089
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the NixOS test fails
```

[933.81s] machine: Last OCR attempt failed. Text was: ["e\n\nGeneral\n\nKey Shortcuts\n\nAppearance\n\n&? Plugins\n\n@ Fav|\n\n@ Frameless window\n\n@ Themes\n\nHide the native title bar. Drag the\n\nJTJ Fav|\n\ntop bar to move the window.\n\nFav|\n\nB Logs\n\nGeneral\n\n=4d Pla\n\n§ What's New\n\n0:00\n\nLanguage\n\n0:00\n\nQO@\n\ne\n\nNo track/\n\n3\n\nViinknowi\n\n[\n\nDl\n\nQ)\n\x0c", "——\n\n:\n\nSearch\n\n.\n\nGeneral\n\nKey Shortcuts\n\nAppearance\n\n@ Fav\n\n&,D Plugins\n\n@ Frameless window\n\nJ—J Fav\n\n@ Themes\n\nFav\n\nT2 Logs\n\nGeneral\n\n—d Pla\n\ng% What's New\n\nLanguage\n\n0:00\n\ne O @ ©\n\n0:00\n\nL\n\nNo trackiaviinknow\n\n1]\n\n)\n\n—\n\no Dl o\n\x0c", "General\n\nG R &\n\nAppearance\n\n&? S{VT4]eF\n\n@ Frameless window\n\n@ I S\n\nHide the native title bar. Drag the\n\ntop bar to move the window.\n\n| BT\n\nGeneral\n\n<> What's New\n\nLanguage\n\ne O ® &\n\x0c"]
[933.81s] !!! Test "Check version" failed with error: "action timed out after 910.68 seconds (timeout=900.0)"
[933.81s] !!! Traceback (most recent call last):
[933.81s] !!!   File "<string>", line 17, in <module>
[933.81s] !!!     machine.wait_for_text('1.39.1')
[933.81s] !!! 
[933.81s] !!! RequestedAssertionFailed: action timed out after 910.68 seconds (timeout=900.0)
```
