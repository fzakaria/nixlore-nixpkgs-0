From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenergy: Build fails with implicit declaration of function rdmsrl_safe/rdmsrl_safe_on_cpu
Date: Mon, 01 Sep 2025 21:09:00 +0000
Message-ID: <438629.c3243257983@nixpkgs.nixlore.dev>
In-Reply-To: <438629@nixpkgs.nixlore.dev>
References: <438629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438629#issuecomment-3243257983
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening the issue! I've created a merge request with the latest commit to address the build failure.

With that said, `zenergy` specifically gives `MangoHud` the readings for the power draw of your CPU, temperature is handled natively by the software.
