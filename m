From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Mon, 30 Mar 2026 19:14:50 +0000
Message-ID: <470035.c4157519712@nixpkgs.nixlore.dev>
In-Reply-To: <470035@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#issuecomment-4157519712
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @RossComputerGuy, could you take a look at my response above regarding the monolithic vs. split build? I understand the preference for using the existing LLVM infrastructure, and I agree that would be ideal long-term. But at the moment, it'd add more complexity than it'd remove.

I'd like to understand if there's a specific remaining blocker, or if we can proceed with the monolithic approach for now and revisit split builds once upstream better supports standalone builds.
