From: "Friendliness" <Friendliness@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elegoo-slicer: init at 1.5.3.5
Date: Wed, 02 Dec 2026 20:22:02 +0000
Message-ID: <561357.c7357623381@nixpkgs.nixlore.dev>
In-Reply-To: <561357@nixpkgs.nixlore.dev>
References: <561357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561357#issuecomment-7357623381
X-GitHub-Login: Friendliness
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright this is very late, my apologies!

There were various dependencies that were required so I've had to work through those along with any patches for Elegoo Slicer. 
I'd done some research and the licensing for one of the dependencies `Elegoo Link` which exists for cloud communication with the printer. That dependency uses `Agora`, the license of Agora doesn't seem to permit distributing the binary so I'll have to think of what to do.

That dependency is not required for LAN printing I believe but I've yet to check.

Maybe I should reach out to the Elegoo repository or Agora? Definitely open for any advice you can give me!
