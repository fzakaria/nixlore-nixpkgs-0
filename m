From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: package abandoned by upstream
Date: Mon, 16 Feb 2026 23:59:11 +0000
Message-ID: <490996.c3911062038@nixpkgs.nixlore.dev>
In-Reply-To: <490996@nixpkgs.nixlore.dev>
References: <490996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-3911062038
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably also affecting the minio-client (mc) ([GitHub Repo](https://github.com/minio/mc)) package.

They seemingly now have a so called "AIStor Client" (binary only as far as i can tell) https://www.min.io/download/aistor-client

> The AIStor Client (mc) is a drop-in replacement for the Open Source MinIO client. AIStor mc has exclusive functionality intended to support licensed AIStor Server deployments.

Source: https://docs.min.io/enterprise/aistor-object-store/reference/cli/

The minio-client Repo isn't archived as of yet but it doesn't seem likely to me it's going to get further maintenace.
