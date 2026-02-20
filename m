From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] labgrid.coordinator.service: Provide the service
Date: Fri, 20 Feb 2026 15:15:37 +0000
Message-ID: <492469.c3935533622@nixpkgs.nixlore.dev>
In-Reply-To: <492469@nixpkgs.nixlore.dev>
References: <492469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492469#issuecomment-3935533622
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, that reference sure comes in handy.

I'd like to add the services piece by piece, but your code gives a good notion of worthwhile additions. So the following is left to do:

- [x] add a test that an enabled service opens the respective port
- [x] perform systemd service hardening
- [x] rename the service to `labgrid.coordinator` to reflect the upcoming others
- [x] the `openFirewall` firewall setting intrigues me

I'll highlight you once I'm done; thanks for the fast response!
