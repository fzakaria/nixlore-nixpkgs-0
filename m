From: "Michael-K-Williams" <Michael-K-Williams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Wed, 10 Sep 2025 22:46:13 +0000
Message-ID: <440557.c3276765421@nixpkgs.nixlore.dev>
In-Reply-To: <440557@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#issuecomment-3276765421
X-GitHub-Login: Michael-K-Williams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cleaned up what I can of the libraries to those which are needed to install and run the app, I've applied your suggestions, (thank you for being so thorough, by the way.) and I've cleaned up the commits. 

In regards to the Microsoft DLLs... there aren't any? It uses Electron/Chromium open-source DLLs to run, as it's an electron app... but it has no Microsoft DLLs. I don't understand where you saw any. 

In addition, I've updated the version of the package, and for the sake of being absolutely definite up to licensing, I have endeavored to get explicit written permission from the developer of EDHM for redistribution.     

You will now find that written permission here: 
    https://github.com/psychicEgg/EDHM/blob/main/REDISTRIBUTION_EXCEPTION.md
