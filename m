From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-panel-colorizer: no translation
Date: Sun, 01 Nov 2026 15:24:34 +0000
Message-ID: <580323.c6559939319@nixpkgs.nixlore.dev>
In-Reply-To: <580323@nixpkgs.nixlore.dev>
References: <580323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580323#issuecomment-6559939319
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a PR that addresses this issue.

The package now compiles the upstream `.po` translation files into `.mo` files during the build using the project's own `kpac` script.

I've successfully built the package and tested the widget in KDE Plasma with the Russian locale. The translations are loaded correctly.

https://github.com/user-attachments/assets/66030896-01c6-482a-8f45-265bf229b5f3

PR: #581802
