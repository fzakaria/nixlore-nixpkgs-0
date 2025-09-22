From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karabiner-elements: fix notarisation
Date: Mon, 22 Sep 2025 13:27:03 +0000
Message-ID: <444622.c3319035522@nixpkgs.nixlore.dev>
In-Reply-To: <444622@nixpkgs.nixlore.dev>
References: <444622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444622#issuecomment-3319035522
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it breaks the notarization if it isnt removed and the profiles are still there, theres two, one with the weird dots and ones without. the oned with dots need to be removed to maintain code signing

Thanks
Ivy
________________________________
From: Michael Hoang ***@***.***>
Sent: Monday, September 22, 2025 11:23 pm
To: NixOS/nixpkgs ***@***.***>
Cc: Ivy Pierlot ***@***.***>; Author ***@***.***>
Subject: Re: [NixOS/nixpkgs] karabiner-elements: fix notarisation (PR #444622)

[https://avatars.githubusercontent.com/u/10492681?s=20&v=4]Enzime left a comment (NixOS/nixpkgs#444622)<https://github.com/NixOS/nixpkgs/pull/444622#issuecomment-3319009260>

This messes up the signatures on the Karabiner-Elements app, what's the purpose of removing the embedded provisioning profiles?

I usually check this using https://www.mothersruin.com/software/Apparency/

Screenshot.2025-09-22.at.3.22.36.pm.png (view on web)<https://github.com/user-attachments/assets/aabf8c4e-0906-411f-a876-d095e0276f7a>

—
Reply to this email directly, view it on GitHub<https://github.com/NixOS/nixpkgs/pull/444622#issuecomment-3319009260>, or unsubscribe<https://github.com/notifications/unsubscribe-auth/AC4FK5VYZN7I7LL55DP5KP33T7Z4ZAVCNFSM6AAAAACHBHNNJCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZTGMJZGAYDSMRWGA>.
You are receiving this because you authored the thread.
