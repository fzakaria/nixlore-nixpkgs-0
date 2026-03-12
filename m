From: "FazalAAli" <FazalAAli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] surfshark: init
Date: Thu, 12 Mar 2026 08:30:16 +0000
Message-ID: <498676.c4044899750@nixpkgs.nixlore.dev>
In-Reply-To: <498676@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676#issuecomment-4044899750
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 , thank you so much for your thorough review! I have resolved all the comments you had. 

I've also removed the manual library linking and manual patch elf. Auto patch elf seems to be doing the right thing. After building with this cleaned up file, the app still works and the libraries are loaded

Thanks again, please let me know if there is anything else
