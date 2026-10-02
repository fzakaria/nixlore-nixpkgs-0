From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemc: default SC_CPLUSPLUS to C++17 in installed headers
Date: Fri, 02 Oct 2026 22:27:46 +0000
Message-ID: <569106.c5962462064@nixpkgs.nixlore.dev>
In-Reply-To: <569106@nixpkgs.nixlore.dev>
References: <569106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569106#issuecomment-5962462064
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's an alternate approach at #569405. i don't know which y'all want to go with, but wanted to mention it here as a possibility. could potentially be a simpler approach.

SystemC only 'officially' supports C++17, so should have the pin by default. I prefer this approach despite the additional complexity. See also #568935.

Thanks @whispersofthedawn.
