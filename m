From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: colour theme resets when older btop is deleted
Date: Mon, 10 Nov 2025 14:27:18 +0000
Message-ID: <460344.c3512012616@nixpkgs.nixlore.dev>
In-Reply-To: <460344@nixpkgs.nixlore.dev>
References: <460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460344#issuecomment-3512012616
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I misread your post originally. I thought you manually set your configuration to the path you found at the binary location. Just set your configuration to the name of the theme you want. Remove the store path for now, as a workaround for the application thinking it needs to set the full path in configuration. My configuration doesn't contain a full path and have never run into that issue, but I manage the file itself instead of letting btop.
