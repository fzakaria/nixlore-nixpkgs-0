From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/actual: services.actual.settings.port keeps port 3000
Date: Tue, 06 Oct 2026 11:11:41 +0000
Message-ID: <570141.c6014987428@nixpkgs.nixlore.dev>
In-Reply-To: <570141@nixpkgs.nixlore.dev>
References: <570141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570141#issuecomment-6014987428
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not test it myself, because I currently don't have actual hosted, but I really don't see how that can be the case. The only place where 3000 occurs in the module is as a default for the port, so if you change that I don't think it can remain anywhere. Also we have a test that changes the port and tests that actual is reachable under the new port. 

> See that http://localhost:3000/ is still online and http://localhost:50001/ is now also online.

How do you see that? Just opening them in the browser? Can you try curling the endpoint, or using nmap to scan if the port is actually open?
