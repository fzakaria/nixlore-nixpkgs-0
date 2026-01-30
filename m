From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] impacket: enable OpenSSL legacy provider in wrappers
Date: Fri, 30 Jan 2026 19:13:02 +0000
Message-ID: <483866.c3825269262@nixpkgs.nixlore.dev>
In-Reply-To: <483866@nixpkgs.nixlore.dev>
References: <483866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483866#issuecomment-3825269262
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain why that is required? What fixes this?

Some of the impacket tools e.g. mssqlclient.py will refuse to connect otherwise because they use ciphers/algorithms which are considered to be legacy by openssl.

This fixes this issue: 
https://github.com/NixOS/nixpkgs/issues/255563
