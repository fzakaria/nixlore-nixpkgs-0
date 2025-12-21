From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support of Cyber Resilience Act
Date: Sun, 21 Dec 2025 02:55:58 +0000
Message-ID: <472828.c3678389228@nixpkgs.nixlore.dev>
In-Reply-To: <472828@nixpkgs.nixlore.dev>
References: <472828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472828#issuecomment-3678389228
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, let's note that:

> The CRA requires manufacturers to create a SBOM with the aim of using it in vulnerability handling

Does not mean:

> it is either required to push software vendors to use CPE (unrealistic) or use a valid-by-design approach such as package URL's.

This is *your* interpretation of a solution to the requirements, in the current context of how it's usually done in the broader ecosystem.

* * *

*This does not mean Nixpkgs and NixOS maintainers need to specifically add CPE data and PURLs or whatever else in Nixpkgs and NixOS.*

Note that this also does not mean that Nixpkgs and NixOS shouldn't do anything to be helpful here. But maintaining our data in sync, when there is ***no*** proper authority, is a drain on resources, and a fool's errand.

So, to anyone reading, please understand that no, the sky is not falling. Nixpkgs and NixOS can do literally nothing today, up until exactly one year in the future, and nothing changes regarding the ability of the poor poor manufacturers from using Nixpkgs and NixOS.

Instead of making this about compliance by checkbox, like many others are trying to push through tooth and nails, let's instead ask ourselves: ***What can Nixpkgs and NixOS do to help users and third parties achieve better introspection, and better vulnerability tracking, within the package set?*** Is there anything outright missing?

I can say from experience at `$WORK` that there isn't much missing within Nixpkgs and NixOS. I have taken down some notes about some stuff, but nothing clearly missing, and nothing that can't be handled outside Nixpkgs and NixOS. **You can already fulfill those requirements from the CRA, yesterday**.

* * *

Cherry-picked passages from the CRA
> (77) In order to facilitate vulnerability analysis, manufacturers should identify and document components contained in the products with digital elements, including by drawing up an SBOM. An SBOM can provide those who manufacture, purchase, and operate software with information that enhances their understanding of the supply chain, which has multiple benefits, in particular it helps manufacturers and users to track known newly emerged vulnerabilities and cybersecurity risks. It is of particular importance that manufacturers ensure that their products with digital elements do not contain vulnerable components developed by third parties. Manufacturers should not be obliged to make the SBOM public.

> (1) identify and document vulnerabilities and components contained in products with digital elements, including by drawing up a software bill of materials in a commonly used and machine-readable format covering at the very least the top-level dependencies of the products;

— https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32024R2847

*(I might not respond to this much since I'm on vacation, and thus not currently `$WORK`ing.)*
