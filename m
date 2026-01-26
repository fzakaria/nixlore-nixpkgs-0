From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet: plugs not packaged with the server
Date: Mon, 26 Jan 2026 19:42:33 +0000
Message-ID: <483982.c3801401996@nixpkgs.nixlore.dev>
In-Reply-To: <483982@nixpkgs.nixlore.dev>
References: <483982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483982#issuecomment-3801401996
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

> After that I went to `Library Manager` and installed two "std" plugins:
> 
> * Tree View
> * Silversearch
> 
> When the download & install was done I was able to search using silversearch or open the tree view.

I'm also testing by freshly installing on an x86 machine in the same way

I cannot switch page to "Library Manager" because the "Page Picker" plug is unavailble.

I have not installed any "extra" plugins into silverbullet. The ones that usually ship with silverbullet are missing ("Page Picker", "Home" and "Command Picker"). I cannot change the page, only follow links (which is slow because every new open page tries to load these default plugs and fails after a timeout - I can see this in the browser logs).

EDIT: sometimes I can get the new version to kind of work if the frontend gets cached from the previous version. This is why I left the `reloadClient` in
