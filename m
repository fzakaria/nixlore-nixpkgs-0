From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_kanidm_1.6.4_=E2=86=92_1.7.3?=
Date: Tue, 02 Sep 2025 05:38:10 +0000
Message-ID: <439180.c3243845972@nixpkgs.nixlore.dev>
In-Reply-To: <439180@nixpkgs.nixlore.dev>
References: <439180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439180#issuecomment-3243845972
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that you still have a system on 23.11 (!) this could indeed affect you if you were try and update that system.

It's on `unstable-small`, 23.11 is just the stateVersion, which is what kanidm checks for in the snippet you linked.

Also, for that particular system, the database changes wouldn't be relevant from my understanding, as it just runs the client.
