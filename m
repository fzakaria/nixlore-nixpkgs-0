From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers: sap-cloud-infrastructure_sci: init, sapcc_ccloud: delete
Date: Thu, 27 Nov 2025 08:55:47 +0000
Message-ID: <465529.c3584801781@nixpkgs.nixlore.dev>
In-Reply-To: <465529@nixpkgs.nixlore.dev>
References: <465529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465529#issuecomment-3584801781
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the new provider a drop in replacement?

it is a drop in replacement, except that resources need to get renamed in the terraform provider as well (regular major upgrade task). as a opt-in i created https://github.com/NixOS/nixpkgs/pull/465531 for 25.11

e.g. https://registry.terraform.io/providers/sapcc/ccloud/latest/docs/resources/arc_agent_bootstrap_v1 became https://registry.terraform.io/providers/SAP-cloud-infrastructure/sci/latest/docs/resources/arc_agent_bootstrap_v1
