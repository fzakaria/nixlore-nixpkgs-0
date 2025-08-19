From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: reference modules closure already created
Date: Tue, 19 Aug 2025 12:49:08 +0000
Message-ID: <434968.c3200627169@nixpkgs.nixlore.dev>
In-Reply-To: <434968@nixpkgs.nixlore.dev>
References: <434968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434968#issuecomment-3200627169
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur Oops, you pushed after I tested this but before I merged and I didn't notice. It's not working with `modulesClosure`, but it did work with `getOutput "modules" kernel`
