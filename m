From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: fails to launch on x86_64-linux
Date: Sat, 06 Sep 2025 09:52:11 +0000
Message-ID: <440379.c3261720964@nixpkgs.nixlore.dev>
In-Reply-To: <440379@nixpkgs.nixlore.dev>
References: <440379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440379#issuecomment-3261720964
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this is an issue that was caused after the big jump from 0.33.1 to 1.0.2. After 0.34.0 the db scheme had changed. The developer said that they will patch it by Monday.

Closing this issue.
