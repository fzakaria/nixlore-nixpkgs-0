From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-chili-theme: module "QtQuick.Controls" failed to load
Date: Thu, 18 Sep 2025 20:44:34 +0000
Message-ID: <443812.c3309664850@nixpkgs.nixlore.dev>
In-Reply-To: <443812@nixpkgs.nixlore.dev>
References: <443812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443812#issuecomment-3309664850
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt5 is basically dead, switch to qt6. (set `services.displayManager.sddm.package`)
