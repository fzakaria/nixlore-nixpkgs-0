From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convertx: init at 0.17.0
Date: Fri, 30 Jan 2026 19:01:42 +0000
Message-ID: <483429.c3825203883@nixpkgs.nixlore.dev>
In-Reply-To: <483429@nixpkgs.nixlore.dev>
References: <483429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483429#issuecomment-3825203883
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone ahead and cleaned up other transitive deps such as ghostscript and poppler, which are already available in their respective packages.

Most conversions I've tried work as intended. Only calibre .docx -> .pdf failed in my tests (probably related to #420293), but other conversions with calibre (eg. .docx -> .epub) work.
