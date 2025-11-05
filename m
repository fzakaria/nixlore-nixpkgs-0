From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] librewolf-unwrapped: 144.0 -> 144.0.2
Date: Wed, 05 Nov 2025 22:13:48 +0000
Message-ID: <458588.c3493775161@nixpkgs.nixlore.dev>
In-Reply-To: <458588@nixpkgs.nixlore.dev>
References: <458588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458588#issuecomment-3493775161
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux:
- [x] starts
- [ ] check about:support 
    - [X] library versions are what you expect to make sure no unexpected things get vendored
    - [ ] encoding/decoding support
        I'm on WSL, so all of mine is software support.
- [x] check media (video) is playing
- [ ] check media (audio) is playing
    I don't have audio set up on my WSL instance.
- [X] check librewolf patches have an effect (e.g. checking the librewolf cookie toggle), we had bugs where LW patches would just be ignored and the browser would be virtually identical to upstream firefox.

I don't have ability to test the unchecked ones now.
