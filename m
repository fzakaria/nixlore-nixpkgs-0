From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fvs2: init at 0.1.5; bottles-unwrapped: add fvs2
Date: Tue, 05 May 2026 17:48:07 +0000
Message-ID: <511730.c4381677005@nixpkgs.nixlore.dev>
In-Reply-To: <511730@nixpkgs.nixlore.dev>
References: <511730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511730#issuecomment-4381677005
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @SuperSandro2000, I feel bad for pinging you, but could you look at this again and possibly merge? The issue linked above have been open for two weeks, and I'd like to have it fixed. `bottles`'s snapshot system is currently broken without this PR and will also crash when closing, which leads subsequent launches to open with a verbose error displayed in the GUI.

`bottles` currently fails to build because `openldap` has a failing test, but I have skipped the test locally and made sure everything worked as it should.
