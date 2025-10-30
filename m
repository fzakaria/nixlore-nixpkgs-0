From: "schromp" <schromp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 09:13:54 +0000
Message-ID: <456702.c3466816190@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#issuecomment-3466816190
X-GitHub-Login: schromp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding me. My bad for not providing the information.

You seem to be defining the build and install phase yourself. In my derivation that wasnt necessary because the tauri hook already did most of that stuff. Is there a reason i havent figured out yet why you are doing this?
