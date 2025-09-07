From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Sun, 07 Sep 2025 12:56:02 +0000
Message-ID: <433122.c3263757175@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#issuecomment-3263757175
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ConnorBaker! Thank you for creating this PR. I have been made aware of it after asking around at NixCon 2025 regarding better support for debugging.

Your understanding of the CMake release types (Release vs. RelWithDebInfo) matches my understanding, and I also agree that packages which contain `separateDebugInfo = true` are supposed to be debuggable by attaching gdb and relying on nixseparatedebuginfod (or similar) to make these debug symbols (and sources) available to gdb on-demand.

What is the best way to help with this PR? Are there open questions we need to sort out? Testing?
