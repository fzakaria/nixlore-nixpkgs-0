From: "Alderi-Tokori" <Alderi-Tokori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: Pop-up Dialogs Not Rendering (UI Freeze) in version `2025.2.2`
Date: Thu, 16 Oct 2025 07:54:17 +0000
Message-ID: <451918.c3409644099@nixpkgs.nixlore.dev>
In-Reply-To: <451918@nixpkgs.nixlore.dev>
References: <451918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451918#issuecomment-3409644099
X-GitHub-Login: Alderi-Tokori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue also happens with PhpStorm `2025.2.2` on my end (my setup is also Nixpkgs unstable 25.11 and Hyprland).

A quick way to test is to try to open the "About" under the "Help" section as said in the original post. The popup doesn't appear and the IDE can't be interacted with anymore. 

I suspect this issue plagues all jetbrains IDEs on version `2025.2.2`; if that is the case and since Datagrip `2025.2.3` doesn't seem to display this faulty behavior, maybe upgrading the packages' versions to `2025.2.3` in nixpkgs will solve the issue.
