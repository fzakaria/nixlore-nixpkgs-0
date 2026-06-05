From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-core: migrate to pyproject
Date: Fri, 05 Jun 2026 10:42:20 +0000
Message-ID: <528252.c4630649473@nixpkgs.nixlore.dev>
In-Reply-To: <528252@nixpkgs.nixlore.dev>
References: <528252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528252#issuecomment-4630649473
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528252`
Commit: [`96cd39ecd8eaf9fba7215b50088375ced1d27861`](https://github.com/NixOS/nixpkgs/commit/96cd39ecd8eaf9fba7215b50088375ced1d27861) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96cd39ecd8eaf9fba7215b50088375ced1d27861..pull/528252/head))
Merge: [`f291159bb3813f327d0ca0a862b90f4361918bc2`](https://github.com/NixOS/nixpkgs/commit/f291159bb3813f327d0ca0a862b90f4361918bc2)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27001428035

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- azure-cli-extensions.connectedk8s
- azure-cli-extensions.connectedk8s.dist
- barman
- barman.dist

  :white_check_mark: 374 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-advisor
- python313Packages.azure-mgmt-advisor.dist
- python313Packages.azure-mgmt-apimanagement
- python313Packages.azure-mgmt-apimanagement.dist
- python313Packages.azure-mgmt-appconfiguration
- python313Packages.azure-mgmt-appconfiguration.dist
- python313Packages.azure-mgmt-appcontainers
- python313Packages.azure-mgmt-appcontainers.dist
- python313Packages.azure-mgmt-applicationinsights
- python313Packages.azure-mgmt-applicationinsights.dist
- python313Packages.azure-mgmt-authorization
- python313Packages.azure-mgmt-authorization.dist
- python313Packages.azure-mgmt-automation
- python313Packages.azure-mgmt-automation.dist
- python313Packages.azure-mgmt-batch
- python313Packages.azure-mgmt-batch.dist
- python313Packages.azure-mgmt-batchai
- python313Packages.azure-mgmt-batchai.dist
- python313Packages.azure-mgmt-billing
- python313Packages.azure-mgmt-billing.dist
- python313Packages.azure-mgmt-botservice
- python313Packages.azure-mgmt-botservice.dist
- python313Packages.azure-mgmt-cdn
- python313Packages.azure-mgmt-cdn.dist
- python313Packages.azure-mgmt-cognitiveservices
- python313Packages.azure-mgmt-cognitiveservices.dist
- python313Packages.azure-mgmt-commerce
- python313Packages.azure-mgmt-commerce.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-consumption
- python313Packages.azure-mgmt-consumption.dist
- python313Packages.azure-mgmt-containerinstance
- python313Packages.azure-mgmt-containerinstance.dist
- python313Packages.azure-mgmt-containerregistry
- python313Packages.azure-mgmt-containerregistry.dist
- python313Packages.azure-mgmt-containerregistrytasks
- python313Packages.azure-mgmt-containerregistrytasks.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python313Packages.azure-mgmt-core
- python313Packages.azure-mgmt-core.dist
- python313Packages.azure-mgmt-cosmosdb
- python313Packages.azure-mgmt-cosmosdb.dist
- python313Packages.azure-mgmt-dashboard
- python313Packages.azure-mgmt-dashboard.dist
- python313Packages.azure-mgmt-databoxedge
- python313Packages.azure-mgmt-databoxedge.dist
- python313Packages.azure-mgmt-databricks
- python313Packages.azure-mgmt-databricks.dist
- python313Packages.azure-mgmt-datafactory
- python313Packages.azure-mgmt-datafactory.dist
- python313Packages.azure-mgmt-datalake-store
- python313Packages.azure-mgmt-datalake-store.dist
- python313Packages.azure-mgmt-datamigration
- python313Packages.azure-mgmt-datamigration.dist
- python313Packages.azure-mgmt-deploymentmanager
- python313Packages.azure-mgmt-deploymentmanager.dist
- python313Packages.azure-mgmt-devtestlabs
- python313Packages.azure-mgmt-devtestlabs.dist
- python313Packages.azure-mgmt-dns
- python313Packages.azure-mgmt-dns.dist
- python313Packages.azure-mgmt-eventgrid
- python313Packages.azure-mgmt-eventgrid.dist
- python313Packages.azure-mgmt-eventhub
- python313Packages.azure-mgmt-eventhub.dist
- python313Packages.azure-mgmt-extendedlocation
- python313Packages.azure-mgmt-extendedlocation.dist
- python313Packages.azure-mgmt-frontdoor
- python313Packages.azure-mgmt-frontdoor.dist
- python313Packages.azure-mgmt-hanaonazure
- python313Packages.azure-mgmt-hanaonazure.dist
- python313Packages.azure-mgmt-hdinsight
- python313Packages.azure-mgmt-hdinsight.dist
- python313Packages.azure-mgmt-hybridcompute
- python313Packages.azure-mgmt-hybridcompute.dist
- python313Packages.azure-mgmt-imagebuilder
- python313Packages.azure-mgmt-imagebuilder.dist
- python313Packages.azure-mgmt-iotcentral
- python313Packages.azure-mgmt-iotcentral.dist
- python313Packages.azure-mgmt-iothub
- python313Packages.azure-mgmt-iothub.dist
- python313Packages.azure-mgmt-iothubprovisioningservices
- python313Packages.azure-mgmt-iothubprovisioningservices.dist
- python313Packages.azure-mgmt-keyvault
- python313Packages.azure-mgmt-keyvault.dist
- python313Packages.azure-mgmt-kusto
- python313Packages.azure-mgmt-kusto.dist
- python313Packages.azure-mgmt-loganalytics
- python313Packages.azure-mgmt-loganalytics.dist
- python313Packages.azure-mgmt-logic
- python313Packages.azure-mgmt-logic.dist
- python313Packages.azure-mgmt-managedservices
- python313Packages.azure-mgmt-managedservices.dist
- python313Packages.azure-mgmt-managementgroups
- python313Packages.azure-mgmt-managementgroups.dist
- python313Packages.azure-mgmt-managementpartner
- python313Packages.azure-mgmt-managementpartner.dist
- python313Packages.azure-mgmt-maps
- python313Packages.azure-mgmt-maps.dist
- python313Packages.azure-mgmt-marketplaceordering
- python313Packages.azure-mgmt-marketplaceordering.dist
- python313Packages.azure-mgmt-media
- python313Packages.azure-mgmt-media.dist
- python313Packages.azure-mgmt-monitor
- python313Packages.azure-mgmt-monitor.dist
- python313Packages.azure-mgmt-msi
- python313Packages.azure-mgmt-msi.dist
- python313Packages.azure-mgmt-mysqlflexibleservers
- python313Packages.azure-mgmt-mysqlflexibleservers.dist
- python313Packages.azure-mgmt-netapp
- python313Packages.azure-mgmt-netapp.dist
- python313Packages.azure-mgmt-network
- python313Packages.azure-mgmt-network.dist
- python313Packages.azure-mgmt-notificationhubs
- python313Packages.azure-mgmt-notificationhubs.dist
- python313Packages.azure-mgmt-policyinsights
- python313Packages.azure-mgmt-policyinsights.dist
- python313Packages.azure-mgmt-postgresqlflexibleservers
- python313Packages.azure-mgmt-postgresqlflexibleservers.dist
- python313Packages.azure-mgmt-powerbiembedded
- python313Packages.azure-mgmt-powerbiembedded.dist
- python313Packages.azure-mgmt-privatedns
- python313Packages.azure-mgmt-privatedns.dist
- python313Packages.azure-mgmt-rdbms
- python313Packages.azure-mgmt-rdbms.dist
- python313Packages.azure-mgmt-recoveryservices
- python313Packages.azure-mgmt-recoveryservices.dist
- python313Packages.azure-mgmt-recoveryservicesbackup
- python313Packages.azure-mgmt-recoveryservicesbackup.dist
- python313Packages.azure-mgmt-redhatopenshift
- python313Packages.azure-mgmt-redhatopenshift.dist
- python313Packages.azure-mgmt-redis
- python313Packages.azure-mgmt-redis.dist
- python313Packages.azure-mgmt-relay
- python313Packages.azure-mgmt-relay.dist
- python313Packages.azure-mgmt-reservations
- python313Packages.azure-mgmt-reservations.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource-deployments
- python313Packages.azure-mgmt-resource-deployments.dist
- python313Packages.azure-mgmt-resource-deploymentscripts
- python313Packages.azure-mgmt-resource-deploymentscripts.dist
- python313Packages.azure-mgmt-resource-deploymentstacks
- python313Packages.azure-mgmt-resource-deploymentstacks.dist
- python313Packages.azure-mgmt-resource-templatespecs
- python313Packages.azure-mgmt-resource-templatespecs.dist
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-scheduler
- python313Packages.azure-mgmt-scheduler.dist
- python313Packages.azure-mgmt-search
- python313Packages.azure-mgmt-search.dist
- python313Packages.azure-mgmt-security
- python313Packages.azure-mgmt-security.dist
- python313Packages.azure-mgmt-servicebus
- python313Packages.azure-mgmt-servicebus.dist
- python313Packages.azure-mgmt-servicefabric
- python313Packages.azure-mgmt-servicefabric.dist
- python313Packages.azure-mgmt-servicefabricmanagedclusters
- python313Packages.azure-mgmt-servicefabricmanagedclusters.dist
- python313Packages.azure-mgmt-servicelinker
- python313Packages.azure-mgmt-servicelinker.dist
- python313Packages.azure-mgmt-signalr
- python313Packages.azure-mgmt-signalr.dist
- python313Packages.azure-mgmt-sql
- python313Packages.azure-mgmt-sql.dist
- python313Packages.azure-mgmt-sqlvirtualmachine
- python313Packages.azure-mgmt-sqlvirtualmachine.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python313Packages.azure-mgmt-subscription
- python313Packages.azure-mgmt-subscription.dist
- python313Packages.azure-mgmt-synapse
- python313Packages.azure-mgmt-synapse.dist
- python313Packages.azure-mgmt-trafficmanager
- python313Packages.azure-mgmt-trafficmanager.dist
- python313Packages.azure-mgmt-web
- python313Packages.azure-mgmt-web.dist
- python313Packages.azure-synapse-artifacts
- python313Packages.azure-synapse-artifacts.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python314Packages.azure-mgmt-advisor
- python314Packages.azure-mgmt-advisor.dist
- python314Packages.azure-mgmt-apimanagement
- python314Packages.azure-mgmt-apimanagement.dist
- python314Packages.azure-mgmt-appconfiguration
- python314Packages.azure-mgmt-appconfiguration.dist
- python314Packages.azure-mgmt-appcontainers
- python314Packages.azure-mgmt-appcontainers.dist
- python314Packages.azure-mgmt-applicationinsights
- python314Packages.azure-mgmt-applicationinsights.dist
- python314Packages.azure-mgmt-authorization
- python314Packages.azure-mgmt-authorization.dist
- python314Packages.azure-mgmt-automation
- python314Packages.azure-mgmt-automation.dist
- python314Packages.azure-mgmt-batch
- python314Packages.azure-mgmt-batch.dist
- python314Packages.azure-mgmt-batchai
- python314Packages.azure-mgmt-batchai.dist
- python314Packages.azure-mgmt-billing
- python314Packages.azure-mgmt-billing.dist
- python314Packages.azure-mgmt-botservice
- python314Packages.azure-mgmt-botservice.dist
- python314Packages.azure-mgmt-cdn
- python314Packages.azure-mgmt-cdn.dist
- python314Packages.azure-mgmt-cognitiveservices
- python314Packages.azure-mgmt-cognitiveservices.dist
- python314Packages.azure-mgmt-commerce
- python314Packages.azure-mgmt-commerce.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-consumption
- python314Packages.azure-mgmt-consumption.dist
- python314Packages.azure-mgmt-containerinstance
- python314Packages.azure-mgmt-containerinstance.dist
- python314Packages.azure-mgmt-containerregistry
- python314Packages.azure-mgmt-containerregistry.dist
- python314Packages.azure-mgmt-containerregistrytasks
- python314Packages.azure-mgmt-containerregistrytasks.dist
- python314Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice.dist
- python314Packages.azure-mgmt-core
- python314Packages.azure-mgmt-core.dist
- python314Packages.azure-mgmt-cosmosdb
- python314Packages.azure-mgmt-cosmosdb.dist
- python314Packages.azure-mgmt-dashboard
- python314Packages.azure-mgmt-dashboard.dist
- python314Packages.azure-mgmt-databoxedge
- python314Packages.azure-mgmt-databoxedge.dist
- python314Packages.azure-mgmt-databricks
- python314Packages.azure-mgmt-databricks.dist
- python314Packages.azure-mgmt-datafactory
- python314Packages.azure-mgmt-datafactory.dist
- python314Packages.azure-mgmt-datalake-store
- python314Packages.azure-mgmt-datalake-store.dist
- python314Packages.azure-mgmt-datamigration
- python314Packages.azure-mgmt-datamigration.dist
- python314Packages.azure-mgmt-deploymentmanager
- python314Packages.azure-mgmt-deploymentmanager.dist
- python314Packages.azure-mgmt-devtestlabs
- python314Packages.azure-mgmt-devtestlabs.dist
- python314Packages.azure-mgmt-dns
- python314Packages.azure-mgmt-dns.dist
- python314Packages.azure-mgmt-eventgrid
- python314Packages.azure-mgmt-eventgrid.dist
- python314Packages.azure-mgmt-eventhub
- python314Packages.azure-mgmt-eventhub.dist
- python314Packages.azure-mgmt-extendedlocation
- python314Packages.azure-mgmt-extendedlocation.dist
- python314Packages.azure-mgmt-frontdoor
- python314Packages.azure-mgmt-frontdoor.dist
- python314Packages.azure-mgmt-hanaonazure
- python314Packages.azure-mgmt-hanaonazure.dist
- python314Packages.azure-mgmt-hdinsight
- python314Packages.azure-mgmt-hdinsight.dist
- python314Packages.azure-mgmt-hybridcompute
- python314Packages.azure-mgmt-hybridcompute.dist
- python314Packages.azure-mgmt-imagebuilder
- python314Packages.azure-mgmt-imagebuilder.dist
- python314Packages.azure-mgmt-iotcentral
- python314Packages.azure-mgmt-iotcentral.dist
- python314Packages.azure-mgmt-iothub
- python314Packages.azure-mgmt-iothub.dist
- python314Packages.azure-mgmt-iothubprovisioningservices
- python314Packages.azure-mgmt-iothubprovisioningservices.dist
- python314Packages.azure-mgmt-keyvault
- python314Packages.azure-mgmt-keyvault.dist
- python314Packages.azure-mgmt-kusto
- python314Packages.azure-mgmt-kusto.dist
- python314Packages.azure-mgmt-loganalytics
- python314Packages.azure-mgmt-loganalytics.dist
- python314Packages.azure-mgmt-logic
- python314Packages.azure-mgmt-logic.dist
- python314Packages.azure-mgmt-managedservices
- python314Packages.azure-mgmt-managedservices.dist
- python314Packages.azure-mgmt-managementgroups
- python314Packages.azure-mgmt-managementgroups.dist
- python314Packages.azure-mgmt-managementpartner
- python314Packages.azure-mgmt-managementpartner.dist
- python314Packages.azure-mgmt-maps
- python314Packages.azure-mgmt-maps.dist
- python314Packages.azure-mgmt-marketplaceordering
- python314Packages.azure-mgmt-marketplaceordering.dist
- python314Packages.azure-mgmt-media
- python314Packages.azure-mgmt-media.dist
- python314Packages.azure-mgmt-monitor
- python314Packages.azure-mgmt-monitor.dist
- python314Packages.azure-mgmt-msi
- python314Packages.azure-mgmt-msi.dist
- python314Packages.azure-mgmt-mysqlflexibleservers
- python314Packages.azure-mgmt-mysqlflexibleservers.dist
- python314Packages.azure-mgmt-netapp
- python314Packages.azure-mgmt-netapp.dist
- python314Packages.azure-mgmt-network
- python314Packages.azure-mgmt-network.dist
- python314Packages.azure-mgmt-notificationhubs
- python314Packages.azure-mgmt-notificationhubs.dist
- python314Packages.azure-mgmt-policyinsights
- python314Packages.azure-mgmt-policyinsights.dist
- python314Packages.azure-mgmt-postgresqlflexibleservers
- python314Packages.azure-mgmt-postgresqlflexibleservers.dist
- python314Packages.azure-mgmt-powerbiembedded
- python314Packages.azure-mgmt-powerbiembedded.dist
- python314Packages.azure-mgmt-privatedns
- python314Packages.azure-mgmt-privatedns.dist
- python314Packages.azure-mgmt-rdbms
- python314Packages.azure-mgmt-rdbms.dist
- python314Packages.azure-mgmt-recoveryservices
- python314Packages.azure-mgmt-recoveryservices.dist
- python314Packages.azure-mgmt-recoveryservicesbackup
- python314Packages.azure-mgmt-recoveryservicesbackup.dist
- python314Packages.azure-mgmt-redhatopenshift
- python314Packages.azure-mgmt-redhatopenshift.dist
- python314Packages.azure-mgmt-redis
- python314Packages.azure-mgmt-redis.dist
- python314Packages.azure-mgmt-relay
- python314Packages.azure-mgmt-relay.dist
- python314Packages.azure-mgmt-reservations
- python314Packages.azure-mgmt-reservations.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource-deployments
- python314Packages.azure-mgmt-resource-deployments.dist
- python314Packages.azure-mgmt-resource-deploymentscripts
- python314Packages.azure-mgmt-resource-deploymentscripts.dist
- python314Packages.azure-mgmt-resource-deploymentstacks
- python314Packages.azure-mgmt-resource-deploymentstacks.dist
- python314Packages.azure-mgmt-resource-templatespecs
- python314Packages.azure-mgmt-resource-templatespecs.dist
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-scheduler
- python314Packages.azure-mgmt-scheduler.dist
- python314Packages.azure-mgmt-search
- python314Packages.azure-mgmt-search.dist
- python314Packages.azure-mgmt-security
- python314Packages.azure-mgmt-security.dist
- python314Packages.azure-mgmt-servicebus
- python314Packages.azure-mgmt-servicebus.dist
- python314Packages.azure-mgmt-servicefabric
- python314Packages.azure-mgmt-servicefabric.dist
- python314Packages.azure-mgmt-servicefabricmanagedclusters
- python314Packages.azure-mgmt-servicefabricmanagedclusters.dist
- python314Packages.azure-mgmt-servicelinker
- python314Packages.azure-mgmt-servicelinker.dist
- python314Packages.azure-mgmt-signalr
- python314Packages.azure-mgmt-signalr.dist
- python314Packages.azure-mgmt-sql
- python314Packages.azure-mgmt-sql.dist
- python314Packages.azure-mgmt-sqlvirtualmachine
- python314Packages.azure-mgmt-sqlvirtualmachine.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-subscription
- python314Packages.azure-mgmt-subscription.dist
- python314Packages.azure-mgmt-synapse
- python314Packages.azure-mgmt-synapse.dist
- python314Packages.azure-mgmt-trafficmanager
- python314Packages.azure-mgmt-trafficmanager.dist
- python314Packages.azure-mgmt-web
- python314Packages.azure-mgmt-web.dist
- python314Packages.azure-synapse-artifacts
- python314Packages.azure-synapse-artifacts.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-linux`

azure-cli-extensions.cloud-service
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>

azure-cli-extensions.connectedk8s
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for connectedk8s-1.11.0-py2.py3-none-any.whl
  - kubernetes==24.2.0 not satisfied by version 35.0.0
  - pycryptodome==3.20.0 not satisfied by version 3.23.0
  - azure-mgmt-hybridcompute==7.0.0 not satisfied by version 9.1.0b2
  - oras==0.2.25 not satisfied by version 0.2.42
  - kubernetes==24.2.0 not satisfied by version 35.0.0
  - pycryptodome==3.20.0 not satisfied by version 3.23.0
  - azure-mgmt-hybridcompute==7.0.0 not satisfied by version 9.1.0b2
  - oras==0.2.25 not satisfied by version 0.2.42</pre>

barman
<pre>tests/test_cloud.py: 10 warnings
  /build/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /build/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /build/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_postgres.py::TestPostgresKeepAlive::test_thread_is_always_terminated - AssertionError: assert True is False
= 1 failed, 3009 passed, 1 skipped, 13 deselected, 126 warnings in 81.23s (0:01:21) =</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- azure-cli-extensions.connectedk8s
- azure-cli-extensions.connectedk8s.dist
- barman
- barman.dist

  :white_check_mark: 373 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-advisor
- python313Packages.azure-mgmt-advisor.dist
- python313Packages.azure-mgmt-apimanagement
- python313Packages.azure-mgmt-apimanagement.dist
- python313Packages.azure-mgmt-appconfiguration
- python313Packages.azure-mgmt-appconfiguration.dist
- python313Packages.azure-mgmt-appcontainers
- python313Packages.azure-mgmt-appcontainers.dist
- python313Packages.azure-mgmt-applicationinsights
- python313Packages.azure-mgmt-applicationinsights.dist
- python313Packages.azure-mgmt-authorization
- python313Packages.azure-mgmt-authorization.dist
- python313Packages.azure-mgmt-automation
- python313Packages.azure-mgmt-automation.dist
- python313Packages.azure-mgmt-batch
- python313Packages.azure-mgmt-batch.dist
- python313Packages.azure-mgmt-batchai
- python313Packages.azure-mgmt-batchai.dist
- python313Packages.azure-mgmt-billing
- python313Packages.azure-mgmt-billing.dist
- python313Packages.azure-mgmt-botservice
- python313Packages.azure-mgmt-botservice.dist
- python313Packages.azure-mgmt-cdn
- python313Packages.azure-mgmt-cdn.dist
- python313Packages.azure-mgmt-cognitiveservices
- python313Packages.azure-mgmt-cognitiveservices.dist
- python313Packages.azure-mgmt-commerce
- python313Packages.azure-mgmt-commerce.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-consumption
- python313Packages.azure-mgmt-consumption.dist
- python313Packages.azure-mgmt-containerinstance
- python313Packages.azure-mgmt-containerinstance.dist
- python313Packages.azure-mgmt-containerregistry
- python313Packages.azure-mgmt-containerregistry.dist
- python313Packages.azure-mgmt-containerregistrytasks
- python313Packages.azure-mgmt-containerregistrytasks.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python313Packages.azure-mgmt-core
- python313Packages.azure-mgmt-core.dist
- python313Packages.azure-mgmt-cosmosdb
- python313Packages.azure-mgmt-cosmosdb.dist
- python313Packages.azure-mgmt-dashboard
- python313Packages.azure-mgmt-dashboard.dist
- python313Packages.azure-mgmt-databoxedge
- python313Packages.azure-mgmt-databoxedge.dist
- python313Packages.azure-mgmt-databricks
- python313Packages.azure-mgmt-databricks.dist
- python313Packages.azure-mgmt-datafactory
- python313Packages.azure-mgmt-datafactory.dist
- python313Packages.azure-mgmt-datalake-store
- python313Packages.azure-mgmt-datalake-store.dist
- python313Packages.azure-mgmt-datamigration
- python313Packages.azure-mgmt-datamigration.dist
- python313Packages.azure-mgmt-deploymentmanager
- python313Packages.azure-mgmt-deploymentmanager.dist
- python313Packages.azure-mgmt-devtestlabs
- python313Packages.azure-mgmt-devtestlabs.dist
- python313Packages.azure-mgmt-dns
- python313Packages.azure-mgmt-dns.dist
- python313Packages.azure-mgmt-eventgrid
- python313Packages.azure-mgmt-eventgrid.dist
- python313Packages.azure-mgmt-eventhub
- python313Packages.azure-mgmt-eventhub.dist
- python313Packages.azure-mgmt-extendedlocation
- python313Packages.azure-mgmt-extendedlocation.dist
- python313Packages.azure-mgmt-frontdoor
- python313Packages.azure-mgmt-frontdoor.dist
- python313Packages.azure-mgmt-hanaonazure
- python313Packages.azure-mgmt-hanaonazure.dist
- python313Packages.azure-mgmt-hdinsight
- python313Packages.azure-mgmt-hdinsight.dist
- python313Packages.azure-mgmt-hybridcompute
- python313Packages.azure-mgmt-hybridcompute.dist
- python313Packages.azure-mgmt-imagebuilder
- python313Packages.azure-mgmt-imagebuilder.dist
- python313Packages.azure-mgmt-iotcentral
- python313Packages.azure-mgmt-iotcentral.dist
- python313Packages.azure-mgmt-iothub
- python313Packages.azure-mgmt-iothub.dist
- python313Packages.azure-mgmt-iothubprovisioningservices
- python313Packages.azure-mgmt-iothubprovisioningservices.dist
- python313Packages.azure-mgmt-keyvault
- python313Packages.azure-mgmt-keyvault.dist
- python313Packages.azure-mgmt-kusto
- python313Packages.azure-mgmt-kusto.dist
- python313Packages.azure-mgmt-loganalytics
- python313Packages.azure-mgmt-loganalytics.dist
- python313Packages.azure-mgmt-logic
- python313Packages.azure-mgmt-logic.dist
- python313Packages.azure-mgmt-managedservices
- python313Packages.azure-mgmt-managedservices.dist
- python313Packages.azure-mgmt-managementgroups
- python313Packages.azure-mgmt-managementgroups.dist
- python313Packages.azure-mgmt-managementpartner
- python313Packages.azure-mgmt-managementpartner.dist
- python313Packages.azure-mgmt-maps
- python313Packages.azure-mgmt-maps.dist
- python313Packages.azure-mgmt-marketplaceordering
- python313Packages.azure-mgmt-marketplaceordering.dist
- python313Packages.azure-mgmt-media
- python313Packages.azure-mgmt-media.dist
- python313Packages.azure-mgmt-monitor
- python313Packages.azure-mgmt-monitor.dist
- python313Packages.azure-mgmt-msi
- python313Packages.azure-mgmt-msi.dist
- python313Packages.azure-mgmt-mysqlflexibleservers
- python313Packages.azure-mgmt-mysqlflexibleservers.dist
- python313Packages.azure-mgmt-netapp
- python313Packages.azure-mgmt-netapp.dist
- python313Packages.azure-mgmt-network
- python313Packages.azure-mgmt-network.dist
- python313Packages.azure-mgmt-notificationhubs
- python313Packages.azure-mgmt-notificationhubs.dist
- python313Packages.azure-mgmt-policyinsights
- python313Packages.azure-mgmt-policyinsights.dist
- python313Packages.azure-mgmt-postgresqlflexibleservers
- python313Packages.azure-mgmt-postgresqlflexibleservers.dist
- python313Packages.azure-mgmt-powerbiembedded
- python313Packages.azure-mgmt-powerbiembedded.dist
- python313Packages.azure-mgmt-privatedns
- python313Packages.azure-mgmt-privatedns.dist
- python313Packages.azure-mgmt-rdbms
- python313Packages.azure-mgmt-rdbms.dist
- python313Packages.azure-mgmt-recoveryservices
- python313Packages.azure-mgmt-recoveryservices.dist
- python313Packages.azure-mgmt-recoveryservicesbackup
- python313Packages.azure-mgmt-recoveryservicesbackup.dist
- python313Packages.azure-mgmt-redhatopenshift
- python313Packages.azure-mgmt-redhatopenshift.dist
- python313Packages.azure-mgmt-redis
- python313Packages.azure-mgmt-redis.dist
- python313Packages.azure-mgmt-relay
- python313Packages.azure-mgmt-relay.dist
- python313Packages.azure-mgmt-reservations
- python313Packages.azure-mgmt-reservations.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource-deployments
- python313Packages.azure-mgmt-resource-deployments.dist
- python313Packages.azure-mgmt-resource-deploymentscripts
- python313Packages.azure-mgmt-resource-deploymentscripts.dist
- python313Packages.azure-mgmt-resource-deploymentstacks
- python313Packages.azure-mgmt-resource-deploymentstacks.dist
- python313Packages.azure-mgmt-resource-templatespecs
- python313Packages.azure-mgmt-resource-templatespecs.dist
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-scheduler
- python313Packages.azure-mgmt-scheduler.dist
- python313Packages.azure-mgmt-search
- python313Packages.azure-mgmt-search.dist
- python313Packages.azure-mgmt-security
- python313Packages.azure-mgmt-security.dist
- python313Packages.azure-mgmt-servicebus
- python313Packages.azure-mgmt-servicebus.dist
- python313Packages.azure-mgmt-servicefabric
- python313Packages.azure-mgmt-servicefabric.dist
- python313Packages.azure-mgmt-servicefabricmanagedclusters
- python313Packages.azure-mgmt-servicefabricmanagedclusters.dist
- python313Packages.azure-mgmt-servicelinker
- python313Packages.azure-mgmt-servicelinker.dist
- python313Packages.azure-mgmt-signalr
- python313Packages.azure-mgmt-signalr.dist
- python313Packages.azure-mgmt-sql
- python313Packages.azure-mgmt-sql.dist
- python313Packages.azure-mgmt-sqlvirtualmachine
- python313Packages.azure-mgmt-sqlvirtualmachine.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python313Packages.azure-mgmt-subscription
- python313Packages.azure-mgmt-subscription.dist
- python313Packages.azure-mgmt-synapse
- python313Packages.azure-mgmt-synapse.dist
- python313Packages.azure-mgmt-trafficmanager
- python313Packages.azure-mgmt-trafficmanager.dist
- python313Packages.azure-mgmt-web
- python313Packages.azure-mgmt-web.dist
- python313Packages.azure-synapse-artifacts
- python313Packages.azure-synapse-artifacts.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python314Packages.azure-mgmt-advisor
- python314Packages.azure-mgmt-advisor.dist
- python314Packages.azure-mgmt-apimanagement
- python314Packages.azure-mgmt-apimanagement.dist
- python314Packages.azure-mgmt-appconfiguration
- python314Packages.azure-mgmt-appconfiguration.dist
- python314Packages.azure-mgmt-appcontainers
- python314Packages.azure-mgmt-appcontainers.dist
- python314Packages.azure-mgmt-applicationinsights
- python314Packages.azure-mgmt-applicationinsights.dist
- python314Packages.azure-mgmt-authorization
- python314Packages.azure-mgmt-authorization.dist
- python314Packages.azure-mgmt-automation
- python314Packages.azure-mgmt-automation.dist
- python314Packages.azure-mgmt-batch
- python314Packages.azure-mgmt-batch.dist
- python314Packages.azure-mgmt-batchai
- python314Packages.azure-mgmt-batchai.dist
- python314Packages.azure-mgmt-billing
- python314Packages.azure-mgmt-billing.dist
- python314Packages.azure-mgmt-botservice
- python314Packages.azure-mgmt-botservice.dist
- python314Packages.azure-mgmt-cdn
- python314Packages.azure-mgmt-cdn.dist
- python314Packages.azure-mgmt-cognitiveservices
- python314Packages.azure-mgmt-cognitiveservices.dist
- python314Packages.azure-mgmt-commerce
- python314Packages.azure-mgmt-commerce.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-consumption
- python314Packages.azure-mgmt-consumption.dist
- python314Packages.azure-mgmt-containerinstance
- python314Packages.azure-mgmt-containerinstance.dist
- python314Packages.azure-mgmt-containerregistry
- python314Packages.azure-mgmt-containerregistry.dist
- python314Packages.azure-mgmt-containerregistrytasks
- python314Packages.azure-mgmt-containerregistrytasks.dist
- python314Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice.dist
- python314Packages.azure-mgmt-core
- python314Packages.azure-mgmt-core.dist
- python314Packages.azure-mgmt-cosmosdb
- python314Packages.azure-mgmt-cosmosdb.dist
- python314Packages.azure-mgmt-dashboard
- python314Packages.azure-mgmt-dashboard.dist
- python314Packages.azure-mgmt-databoxedge
- python314Packages.azure-mgmt-databoxedge.dist
- python314Packages.azure-mgmt-databricks
- python314Packages.azure-mgmt-databricks.dist
- python314Packages.azure-mgmt-datafactory
- python314Packages.azure-mgmt-datafactory.dist
- python314Packages.azure-mgmt-datalake-store
- python314Packages.azure-mgmt-datalake-store.dist
- python314Packages.azure-mgmt-datamigration
- python314Packages.azure-mgmt-datamigration.dist
- python314Packages.azure-mgmt-deploymentmanager
- python314Packages.azure-mgmt-deploymentmanager.dist
- python314Packages.azure-mgmt-devtestlabs
- python314Packages.azure-mgmt-devtestlabs.dist
- python314Packages.azure-mgmt-dns
- python314Packages.azure-mgmt-dns.dist
- python314Packages.azure-mgmt-eventgrid
- python314Packages.azure-mgmt-eventgrid.dist
- python314Packages.azure-mgmt-eventhub
- python314Packages.azure-mgmt-eventhub.dist
- python314Packages.azure-mgmt-extendedlocation
- python314Packages.azure-mgmt-extendedlocation.dist
- python314Packages.azure-mgmt-frontdoor
- python314Packages.azure-mgmt-frontdoor.dist
- python314Packages.azure-mgmt-hanaonazure
- python314Packages.azure-mgmt-hanaonazure.dist
- python314Packages.azure-mgmt-hdinsight
- python314Packages.azure-mgmt-hdinsight.dist
- python314Packages.azure-mgmt-hybridcompute
- python314Packages.azure-mgmt-hybridcompute.dist
- python314Packages.azure-mgmt-imagebuilder
- python314Packages.azure-mgmt-imagebuilder.dist
- python314Packages.azure-mgmt-iotcentral
- python314Packages.azure-mgmt-iotcentral.dist
- python314Packages.azure-mgmt-iothub
- python314Packages.azure-mgmt-iothub.dist
- python314Packages.azure-mgmt-iothubprovisioningservices
- python314Packages.azure-mgmt-iothubprovisioningservices.dist
- python314Packages.azure-mgmt-keyvault
- python314Packages.azure-mgmt-keyvault.dist
- python314Packages.azure-mgmt-kusto
- python314Packages.azure-mgmt-kusto.dist
- python314Packages.azure-mgmt-loganalytics
- python314Packages.azure-mgmt-loganalytics.dist
- python314Packages.azure-mgmt-logic
- python314Packages.azure-mgmt-logic.dist
- python314Packages.azure-mgmt-managedservices
- python314Packages.azure-mgmt-managedservices.dist
- python314Packages.azure-mgmt-managementgroups
- python314Packages.azure-mgmt-managementgroups.dist
- python314Packages.azure-mgmt-managementpartner
- python314Packages.azure-mgmt-managementpartner.dist
- python314Packages.azure-mgmt-maps
- python314Packages.azure-mgmt-maps.dist
- python314Packages.azure-mgmt-marketplaceordering
- python314Packages.azure-mgmt-marketplaceordering.dist
- python314Packages.azure-mgmt-media
- python314Packages.azure-mgmt-media.dist
- python314Packages.azure-mgmt-monitor
- python314Packages.azure-mgmt-monitor.dist
- python314Packages.azure-mgmt-msi
- python314Packages.azure-mgmt-msi.dist
- python314Packages.azure-mgmt-mysqlflexibleservers
- python314Packages.azure-mgmt-mysqlflexibleservers.dist
- python314Packages.azure-mgmt-netapp
- python314Packages.azure-mgmt-netapp.dist
- python314Packages.azure-mgmt-network
- python314Packages.azure-mgmt-network.dist
- python314Packages.azure-mgmt-notificationhubs
- python314Packages.azure-mgmt-notificationhubs.dist
- python314Packages.azure-mgmt-policyinsights
- python314Packages.azure-mgmt-policyinsights.dist
- python314Packages.azure-mgmt-postgresqlflexibleservers
- python314Packages.azure-mgmt-postgresqlflexibleservers.dist
- python314Packages.azure-mgmt-powerbiembedded
- python314Packages.azure-mgmt-powerbiembedded.dist
- python314Packages.azure-mgmt-privatedns
- python314Packages.azure-mgmt-privatedns.dist
- python314Packages.azure-mgmt-rdbms
- python314Packages.azure-mgmt-rdbms.dist
- python314Packages.azure-mgmt-recoveryservices
- python314Packages.azure-mgmt-recoveryservices.dist
- python314Packages.azure-mgmt-recoveryservicesbackup
- python314Packages.azure-mgmt-recoveryservicesbackup.dist
- python314Packages.azure-mgmt-redhatopenshift
- python314Packages.azure-mgmt-redhatopenshift.dist
- python314Packages.azure-mgmt-redis
- python314Packages.azure-mgmt-redis.dist
- python314Packages.azure-mgmt-relay
- python314Packages.azure-mgmt-relay.dist
- python314Packages.azure-mgmt-reservations
- python314Packages.azure-mgmt-reservations.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource-deployments
- python314Packages.azure-mgmt-resource-deployments.dist
- python314Packages.azure-mgmt-resource-deploymentscripts
- python314Packages.azure-mgmt-resource-deploymentscripts.dist
- python314Packages.azure-mgmt-resource-deploymentstacks
- python314Packages.azure-mgmt-resource-deploymentstacks.dist
- python314Packages.azure-mgmt-resource-templatespecs
- python314Packages.azure-mgmt-resource-templatespecs.dist
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-scheduler
- python314Packages.azure-mgmt-scheduler.dist
- python314Packages.azure-mgmt-search
- python314Packages.azure-mgmt-search.dist
- python314Packages.azure-mgmt-security
- python314Packages.azure-mgmt-security.dist
- python314Packages.azure-mgmt-servicebus
- python314Packages.azure-mgmt-servicebus.dist
- python314Packages.azure-mgmt-servicefabric
- python314Packages.azure-mgmt-servicefabric.dist
- python314Packages.azure-mgmt-servicefabricmanagedclusters
- python314Packages.azure-mgmt-servicefabricmanagedclusters.dist
- python314Packages.azure-mgmt-servicelinker
- python314Packages.azure-mgmt-servicelinker.dist
- python314Packages.azure-mgmt-signalr
- python314Packages.azure-mgmt-signalr.dist
- python314Packages.azure-mgmt-sql
- python314Packages.azure-mgmt-sql.dist
- python314Packages.azure-mgmt-sqlvirtualmachine
- python314Packages.azure-mgmt-sqlvirtualmachine.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-subscription
- python314Packages.azure-mgmt-subscription.dist
- python314Packages.azure-mgmt-synapse
- python314Packages.azure-mgmt-synapse.dist
- python314Packages.azure-mgmt-trafficmanager
- python314Packages.azure-mgmt-trafficmanager.dist
- python314Packages.azure-mgmt-web
- python314Packages.azure-mgmt-web.dist
- python314Packages.azure-synapse-artifacts
- python314Packages.azure-synapse-artifacts.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist

---

Error logs: `aarch64-linux`

azure-cli-extensions.cloud-service
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>

azure-cli-extensions.connectedk8s
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for connectedk8s-1.11.0-py2.py3-none-any.whl
  - kubernetes==24.2.0 not satisfied by version 35.0.0
  - pycryptodome==3.20.0 not satisfied by version 3.23.0
  - azure-mgmt-hybridcompute==7.0.0 not satisfied by version 9.1.0b2
  - oras==0.2.25 not satisfied by version 0.2.42
  - kubernetes==24.2.0 not satisfied by version 35.0.0
  - pycryptodome==3.20.0 not satisfied by version 3.23.0
  - azure-mgmt-hybridcompute==7.0.0 not satisfied by version 9.1.0b2
  - oras==0.2.25 not satisfied by version 0.2.42</pre>

barman
<pre>tests/test_cloud.py: 10 warnings
  /build/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /build/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /build/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_postgres.py::TestPostgresKeepAlive::test_thread_is_always_terminated - AssertionError: assert True is False
=== 1 failed, 3009 passed, 1 skipped, 13 deselected, 126 warnings in 45.72s ====</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- azure-cli-extensions.connectedk8s
- azure-cli-extensions.connectedk8s.dist
- barman
- barman.dist
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist

  :white_check_mark: 366 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4.dist
- python313Packages.azure-mgmt-advisor
- python313Packages.azure-mgmt-advisor.dist
- python313Packages.azure-mgmt-apimanagement
- python313Packages.azure-mgmt-apimanagement.dist
- python313Packages.azure-mgmt-appconfiguration
- python313Packages.azure-mgmt-appconfiguration.dist
- python313Packages.azure-mgmt-appcontainers
- python313Packages.azure-mgmt-appcontainers.dist
- python313Packages.azure-mgmt-applicationinsights
- python313Packages.azure-mgmt-applicationinsights.dist
- python313Packages.azure-mgmt-authorization
- python313Packages.azure-mgmt-authorization.dist
- python313Packages.azure-mgmt-automation
- python313Packages.azure-mgmt-automation.dist
- python313Packages.azure-mgmt-batch
- python313Packages.azure-mgmt-batch.dist
- python313Packages.azure-mgmt-batchai
- python313Packages.azure-mgmt-batchai.dist
- python313Packages.azure-mgmt-billing
- python313Packages.azure-mgmt-billing.dist
- python313Packages.azure-mgmt-botservice
- python313Packages.azure-mgmt-botservice.dist
- python313Packages.azure-mgmt-cdn
- python313Packages.azure-mgmt-cdn.dist
- python313Packages.azure-mgmt-cognitiveservices
- python313Packages.azure-mgmt-cognitiveservices.dist
- python313Packages.azure-mgmt-commerce
- python313Packages.azure-mgmt-commerce.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-consumption
- python313Packages.azure-mgmt-consumption.dist
- python313Packages.azure-mgmt-containerinstance
- python313Packages.azure-mgmt-containerinstance.dist
- python313Packages.azure-mgmt-containerregistry
- python313Packages.azure-mgmt-containerregistry.dist
- python313Packages.azure-mgmt-containerregistrytasks
- python313Packages.azure-mgmt-containerregistrytasks.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python313Packages.azure-mgmt-core
- python313Packages.azure-mgmt-core.dist
- python313Packages.azure-mgmt-cosmosdb
- python313Packages.azure-mgmt-cosmosdb.dist
- python313Packages.azure-mgmt-dashboard
- python313Packages.azure-mgmt-dashboard.dist
- python313Packages.azure-mgmt-databoxedge
- python313Packages.azure-mgmt-databoxedge.dist
- python313Packages.azure-mgmt-databricks
- python313Packages.azure-mgmt-databricks.dist
- python313Packages.azure-mgmt-datafactory
- python313Packages.azure-mgmt-datafactory.dist
- python313Packages.azure-mgmt-datalake-store
- python313Packages.azure-mgmt-datalake-store.dist
- python313Packages.azure-mgmt-datamigration
- python313Packages.azure-mgmt-datamigration.dist
- python313Packages.azure-mgmt-deploymentmanager
- python313Packages.azure-mgmt-deploymentmanager.dist
- python313Packages.azure-mgmt-devtestlabs
- python313Packages.azure-mgmt-devtestlabs.dist
- python313Packages.azure-mgmt-dns
- python313Packages.azure-mgmt-dns.dist
- python313Packages.azure-mgmt-eventgrid
- python313Packages.azure-mgmt-eventgrid.dist
- python313Packages.azure-mgmt-eventhub
- python313Packages.azure-mgmt-eventhub.dist
- python313Packages.azure-mgmt-extendedlocation
- python313Packages.azure-mgmt-extendedlocation.dist
- python313Packages.azure-mgmt-frontdoor
- python313Packages.azure-mgmt-frontdoor.dist
- python313Packages.azure-mgmt-hanaonazure
- python313Packages.azure-mgmt-hanaonazure.dist
- python313Packages.azure-mgmt-hdinsight
- python313Packages.azure-mgmt-hdinsight.dist
- python313Packages.azure-mgmt-hybridcompute
- python313Packages.azure-mgmt-hybridcompute.dist
- python313Packages.azure-mgmt-imagebuilder
- python313Packages.azure-mgmt-imagebuilder.dist
- python313Packages.azure-mgmt-iotcentral
- python313Packages.azure-mgmt-iotcentral.dist
- python313Packages.azure-mgmt-iothub
- python313Packages.azure-mgmt-iothub.dist
- python313Packages.azure-mgmt-iothubprovisioningservices
- python313Packages.azure-mgmt-iothubprovisioningservices.dist
- python313Packages.azure-mgmt-keyvault
- python313Packages.azure-mgmt-keyvault.dist
- python313Packages.azure-mgmt-kusto
- python313Packages.azure-mgmt-kusto.dist
- python313Packages.azure-mgmt-loganalytics
- python313Packages.azure-mgmt-loganalytics.dist
- python313Packages.azure-mgmt-logic
- python313Packages.azure-mgmt-logic.dist
- python313Packages.azure-mgmt-managedservices
- python313Packages.azure-mgmt-managedservices.dist
- python313Packages.azure-mgmt-managementgroups
- python313Packages.azure-mgmt-managementgroups.dist
- python313Packages.azure-mgmt-managementpartner
- python313Packages.azure-mgmt-managementpartner.dist
- python313Packages.azure-mgmt-maps
- python313Packages.azure-mgmt-maps.dist
- python313Packages.azure-mgmt-marketplaceordering
- python313Packages.azure-mgmt-marketplaceordering.dist
- python313Packages.azure-mgmt-media
- python313Packages.azure-mgmt-media.dist
- python313Packages.azure-mgmt-monitor
- python313Packages.azure-mgmt-monitor.dist
- python313Packages.azure-mgmt-msi
- python313Packages.azure-mgmt-msi.dist
- python313Packages.azure-mgmt-mysqlflexibleservers
- python313Packages.azure-mgmt-mysqlflexibleservers.dist
- python313Packages.azure-mgmt-netapp
- python313Packages.azure-mgmt-netapp.dist
- python313Packages.azure-mgmt-network
- python313Packages.azure-mgmt-network.dist
- python313Packages.azure-mgmt-notificationhubs
- python313Packages.azure-mgmt-notificationhubs.dist
- python313Packages.azure-mgmt-policyinsights
- python313Packages.azure-mgmt-policyinsights.dist
- python313Packages.azure-mgmt-postgresqlflexibleservers
- python313Packages.azure-mgmt-postgresqlflexibleservers.dist
- python313Packages.azure-mgmt-powerbiembedded
- python313Packages.azure-mgmt-powerbiembedded.dist
- python313Packages.azure-mgmt-privatedns
- python313Packages.azure-mgmt-privatedns.dist
- python313Packages.azure-mgmt-rdbms
- python313Packages.azure-mgmt-rdbms.dist
- python313Packages.azure-mgmt-recoveryservices
- python313Packages.azure-mgmt-recoveryservices.dist
- python313Packages.azure-mgmt-recoveryservicesbackup
- python313Packages.azure-mgmt-recoveryservicesbackup.dist
- python313Packages.azure-mgmt-redhatopenshift
- python313Packages.azure-mgmt-redhatopenshift.dist
- python313Packages.azure-mgmt-redis
- python313Packages.azure-mgmt-redis.dist
- python313Packages.azure-mgmt-relay
- python313Packages.azure-mgmt-relay.dist
- python313Packages.azure-mgmt-reservations
- python313Packages.azure-mgmt-reservations.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource-deployments
- python313Packages.azure-mgmt-resource-deployments.dist
- python313Packages.azure-mgmt-resource-deploymentscripts
- python313Packages.azure-mgmt-resource-deploymentscripts.dist
- python313Packages.azure-mgmt-resource-deploymentstacks
- python313Packages.azure-mgmt-resource-deploymentstacks.dist
- python313Packages.azure-mgmt-resource-templatespecs
- python313Packages.azure-mgmt-resource-templatespecs.dist
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-scheduler
- python313Packages.azure-mgmt-scheduler.dist
- python313Packages.azure-mgmt-search
- python313Packages.azure-mgmt-search.dist
- python313Packages.azure-mgmt-security
- python313Packages.azure-mgmt-security.dist
- python313Packages.azure-mgmt-servicebus
- python313Packages.azure-mgmt-servicebus.dist
- python313Packages.azure-mgmt-servicefabric
- python313Packages.azure-mgmt-servicefabric.dist
- python313Packages.azure-mgmt-servicefabricmanagedclusters
- python313Packages.azure-mgmt-servicefabricmanagedclusters.dist
- python313Packages.azure-mgmt-servicelinker
- python313Packages.azure-mgmt-servicelinker.dist
- python313Packages.azure-mgmt-signalr
- python313Packages.azure-mgmt-signalr.dist
- python313Packages.azure-mgmt-sql
- python313Packages.azure-mgmt-sql.dist
- python313Packages.azure-mgmt-sqlvirtualmachine
- python313Packages.azure-mgmt-sqlvirtualmachine.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python313Packages.azure-mgmt-subscription
- python313Packages.azure-mgmt-subscription.dist
- python313Packages.azure-mgmt-synapse
- python313Packages.azure-mgmt-synapse.dist
- python313Packages.azure-mgmt-trafficmanager
- python313Packages.azure-mgmt-trafficmanager.dist
- python313Packages.azure-mgmt-web
- python313Packages.azure-mgmt-web.dist
- python313Packages.azure-synapse-artifacts
- python313Packages.azure-synapse-artifacts.dist
- python314Packages.azure-mgmt-advisor
- python314Packages.azure-mgmt-advisor.dist
- python314Packages.azure-mgmt-apimanagement
- python314Packages.azure-mgmt-apimanagement.dist
- python314Packages.azure-mgmt-appconfiguration
- python314Packages.azure-mgmt-appconfiguration.dist
- python314Packages.azure-mgmt-appcontainers
- python314Packages.azure-mgmt-appcontainers.dist
- python314Packages.azure-mgmt-applicationinsights
- python314Packages.azure-mgmt-applicationinsights.dist
- python314Packages.azure-mgmt-authorization
- python314Packages.azure-mgmt-authorization.dist
- python314Packages.azure-mgmt-automation
- python314Packages.azure-mgmt-automation.dist
- python314Packages.azure-mgmt-batch
- python314Packages.azure-mgmt-batch.dist
- python314Packages.azure-mgmt-batchai
- python314Packages.azure-mgmt-batchai.dist
- python314Packages.azure-mgmt-billing
- python314Packages.azure-mgmt-billing.dist
- python314Packages.azure-mgmt-botservice
- python314Packages.azure-mgmt-botservice.dist
- python314Packages.azure-mgmt-cdn
- python314Packages.azure-mgmt-cdn.dist
- python314Packages.azure-mgmt-cognitiveservices
- python314Packages.azure-mgmt-cognitiveservices.dist
- python314Packages.azure-mgmt-commerce
- python314Packages.azure-mgmt-commerce.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-consumption
- python314Packages.azure-mgmt-consumption.dist
- python314Packages.azure-mgmt-containerinstance
- python314Packages.azure-mgmt-containerinstance.dist
- python314Packages.azure-mgmt-containerregistry
- python314Packages.azure-mgmt-containerregistry.dist
- python314Packages.azure-mgmt-containerregistrytasks
- python314Packages.azure-mgmt-containerregistrytasks.dist
- python314Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice.dist
- python314Packages.azure-mgmt-core
- python314Packages.azure-mgmt-core.dist
- python314Packages.azure-mgmt-cosmosdb
- python314Packages.azure-mgmt-cosmosdb.dist
- python314Packages.azure-mgmt-dashboard
- python314Packages.azure-mgmt-dashboard.dist
- python314Packages.azure-mgmt-databoxedge
- python314Packages.azure-mgmt-databoxedge.dist
- python314Packages.azure-mgmt-databricks
- python314Packages.azure-mgmt-databricks.dist
- python314Packages.azure-mgmt-datafactory
- python314Packages.azure-mgmt-datafactory.dist
- python314Packages.azure-mgmt-datalake-store
- python314Packages.azure-mgmt-datalake-store.dist
- python314Packages.azure-mgmt-datamigration
- python314Packages.azure-mgmt-datamigration.dist
- python314Packages.azure-mgmt-deploymentmanager
- python314Packages.azure-mgmt-deploymentmanager.dist
- python314Packages.azure-mgmt-devtestlabs
- python314Packages.azure-mgmt-devtestlabs.dist
- python314Packages.azure-mgmt-dns
- python314Packages.azure-mgmt-dns.dist
- python314Packages.azure-mgmt-eventgrid
- python314Packages.azure-mgmt-eventgrid.dist
- python314Packages.azure-mgmt-eventhub
- python314Packages.azure-mgmt-eventhub.dist
- python314Packages.azure-mgmt-extendedlocation
- python314Packages.azure-mgmt-extendedlocation.dist
- python314Packages.azure-mgmt-frontdoor
- python314Packages.azure-mgmt-frontdoor.dist
- python314Packages.azure-mgmt-hanaonazure
- python314Packages.azure-mgmt-hanaonazure.dist
- python314Packages.azure-mgmt-hdinsight
- python314Packages.azure-mgmt-hdinsight.dist
- python314Packages.azure-mgmt-hybridcompute
- python314Packages.azure-mgmt-hybridcompute.dist
- python314Packages.azure-mgmt-imagebuilder
- python314Packages.azure-mgmt-imagebuilder.dist
- python314Packages.azure-mgmt-iotcentral
- python314Packages.azure-mgmt-iotcentral.dist
- python314Packages.azure-mgmt-iothub
- python314Packages.azure-mgmt-iothub.dist
- python314Packages.azure-mgmt-iothubprovisioningservices
- python314Packages.azure-mgmt-iothubprovisioningservices.dist
- python314Packages.azure-mgmt-keyvault
- python314Packages.azure-mgmt-keyvault.dist
- python314Packages.azure-mgmt-kusto
- python314Packages.azure-mgmt-kusto.dist
- python314Packages.azure-mgmt-loganalytics
- python314Packages.azure-mgmt-loganalytics.dist
- python314Packages.azure-mgmt-logic
- python314Packages.azure-mgmt-logic.dist
- python314Packages.azure-mgmt-managedservices
- python314Packages.azure-mgmt-managedservices.dist
- python314Packages.azure-mgmt-managementgroups
- python314Packages.azure-mgmt-managementgroups.dist
- python314Packages.azure-mgmt-managementpartner
- python314Packages.azure-mgmt-managementpartner.dist
- python314Packages.azure-mgmt-maps
- python314Packages.azure-mgmt-maps.dist
- python314Packages.azure-mgmt-marketplaceordering
- python314Packages.azure-mgmt-marketplaceordering.dist
- python314Packages.azure-mgmt-media
- python314Packages.azure-mgmt-media.dist
- python314Packages.azure-mgmt-monitor
- python314Packages.azure-mgmt-monitor.dist
- python314Packages.azure-mgmt-msi
- python314Packages.azure-mgmt-msi.dist
- python314Packages.azure-mgmt-mysqlflexibleservers
- python314Packages.azure-mgmt-mysqlflexibleservers.dist
- python314Packages.azure-mgmt-netapp
- python314Packages.azure-mgmt-netapp.dist
- python314Packages.azure-mgmt-network
- python314Packages.azure-mgmt-network.dist
- python314Packages.azure-mgmt-notificationhubs
- python314Packages.azure-mgmt-notificationhubs.dist
- python314Packages.azure-mgmt-policyinsights
- python314Packages.azure-mgmt-policyinsights.dist
- python314Packages.azure-mgmt-postgresqlflexibleservers
- python314Packages.azure-mgmt-postgresqlflexibleservers.dist
- python314Packages.azure-mgmt-powerbiembedded
- python314Packages.azure-mgmt-powerbiembedded.dist
- python314Packages.azure-mgmt-privatedns
- python314Packages.azure-mgmt-privatedns.dist
- python314Packages.azure-mgmt-rdbms
- python314Packages.azure-mgmt-rdbms.dist
- python314Packages.azure-mgmt-recoveryservices
- python314Packages.azure-mgmt-recoveryservices.dist
- python314Packages.azure-mgmt-recoveryservicesbackup
- python314Packages.azure-mgmt-recoveryservicesbackup.dist
- python314Packages.azure-mgmt-redhatopenshift
- python314Packages.azure-mgmt-redhatopenshift.dist
- python314Packages.azure-mgmt-redis
- python314Packages.azure-mgmt-redis.dist
- python314Packages.azure-mgmt-relay
- python314Packages.azure-mgmt-relay.dist
- python314Packages.azure-mgmt-reservations
- python314Packages.azure-mgmt-reservations.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource-deployments
- python314Packages.azure-mgmt-resource-deployments.dist
- python314Packages.azure-mgmt-resource-deploymentscripts
- python314Packages.azure-mgmt-resource-deploymentscripts.dist
- python314Packages.azure-mgmt-resource-deploymentstacks
- python314Packages.azure-mgmt-resource-deploymentstacks.dist
- python314Packages.azure-mgmt-resource-templatespecs
- python314Packages.azure-mgmt-resource-templatespecs.dist
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-scheduler
- python314Packages.azure-mgmt-scheduler.dist
- python314Packages.azure-mgmt-search
- python314Packages.azure-mgmt-search.dist
- python314Packages.azure-mgmt-security
- python314Packages.azure-mgmt-security.dist
- python314Packages.azure-mgmt-servicebus
- python314Packages.azure-mgmt-servicebus.dist
- python314Packages.azure-mgmt-servicefabric
- python314Packages.azure-mgmt-servicefabric.dist
- python314Packages.azure-mgmt-servicefabricmanagedclusters
- python314Packages.azure-mgmt-servicefabricmanagedclusters.dist
- python314Packages.azure-mgmt-servicelinker
- python314Packages.azure-mgmt-servicelinker.dist
- python314Packages.azure-mgmt-signalr
- python314Packages.azure-mgmt-signalr.dist
- python314Packages.azure-mgmt-sql
- python314Packages.azure-mgmt-sql.dist
- python314Packages.azure-mgmt-sqlvirtualmachine
- python314Packages.azure-mgmt-sqlvirtualmachine.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-subscription
- python314Packages.azure-mgmt-subscription.dist
- python314Packages.azure-mgmt-synapse
- python314Packages.azure-mgmt-synapse.dist
- python314Packages.azure-mgmt-trafficmanager
- python314Packages.azure-mgmt-trafficmanager.dist
- python314Packages.azure-mgmt-web
- python314Packages.azure-mgmt-web.dist
- python314Packages.azure-synapse-artifacts
- python314Packages.azure-synapse-artifacts.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-darwin`

azure-cli-extensions.cloud-service
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>

azure-cli-extensions.connectedk8s
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for connectedk8s-1.11.0-py2.py3-none-any.whl
  - kubernetes==24.2.0 not satisfied by version 35.0.0
  - pycryptodome==3.20.0 not satisfied by version 3.23.0
  - azure-mgmt-hybridcompute==7.0.0 not satisfied by version 9.1.0b2
  - oras==0.2.25 not satisfied by version 0.2.42
  - kubernetes==24.2.0 not satisfied by version 35.0.0
  - pycryptodome==3.20.0 not satisfied by version 3.23.0
  - azure-mgmt-hybridcompute==7.0.0 not satisfied by version 9.1.0b2
  - oras==0.2.25 not satisfied by version 0.2.42</pre>

barman
<pre>tests/test_cloud.py: 10 warnings
  /nix/build/nix-5160-702707937/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /nix/build/nix-5160-702707937/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /nix/build/nix-5160-702707937/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fs.py::TestUnixLocalCommand::test_get_path_device_number - barman.exceptions.FsOperationFailed: Failed to get file mode for /nix/build...
= 1 failed, 3008 passed, 1 skipped, 14 deselected, 126 warnings in 218.95s (0:03:38) =</pre>

pgadmin4-desktopmode
<pre>➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: CHANGELOG.md
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: LICENSE
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4/package.tgz
➤ YN0000: │ /nix/build/nix-5160-702708018/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Done in 0s 640ms
(node:15141) Warning: File descriptor 18 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 13s 162ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ Error: While persisting /nix/build/nix-5160-702708018/source/web/.yarn/cache/@babel-core-npm-7.29.0-a74bfc561b-5127d2e8e8.zip/node_modules/@babel/core/ -&gt; /nix/build/nix-5160-702708018/source/web/node_modules/@babel/core EBADF: bad file descriptor, write
➤ YN0000: └ Completed in 4s 701ms
➤ YN0000: · Failed with errors in 18s 914ms</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- azure-cli-extensions.connectedk8s
- azure-cli-extensions.connectedk8s.dist
- barman
- barman.dist

  :white_check_mark: 374 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-advisor
- python313Packages.azure-mgmt-advisor.dist
- python313Packages.azure-mgmt-apimanagement
- python313Packages.azure-mgmt-apimanagement.dist
- python313Packages.azure-mgmt-appconfiguration
- python313Packages.azure-mgmt-appconfiguration.dist
- python313Packages.azure-mgmt-appcontainers
- python313Packages.azure-mgmt-appcontainers.dist
- python313Packages.azure-mgmt-applicationinsights
- python313Packages.azure-mgmt-applicationinsights.dist
- python313Packages.azure-mgmt-authorization
- python313Packages.azure-mgmt-authorization.dist
- python313Packages.azure-mgmt-automation
- python313Packages.azure-mgmt-automation.dist
- python313Packages.azure-mgmt-batch
- python313Packages.azure-mgmt-batch.dist
- python313Packages.azure-mgmt-batchai
- python313Packages.azure-mgmt-batchai.dist
- python313Packages.azure-mgmt-billing
- python313Packages.azure-mgmt-billing.dist
- python313Packages.azure-mgmt-botservice
- python313Packages.azure-mgmt-botservice.dist
- python313Packages.azure-mgmt-cdn
- python313Packages.azure-mgmt-cdn.dist
- python313Packages.azure-mgmt-cognitiveservices
- python313Packages.azure-mgmt-cognitiveservices.dist
- python313Packages.azure-mgmt-commerce
- python313Packages.azure-mgmt-commerce.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-consumption
- python313Packages.azure-mgmt-consumption.dist
- python313Packages.azure-mgmt-containerinstance
- python313Packages.azure-mgmt-containerinstance.dist
- python313Packages.azure-mgmt-containerregistry
- python313Packages.azure-mgmt-containerregistry.dist
- python313Packages.azure-mgmt-containerregistrytasks
- python313Packages.azure-mgmt-containerregistrytasks.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python313Packages.azure-mgmt-core
- python313Packages.azure-mgmt-core.dist
- python313Packages.azure-mgmt-cosmosdb
- python313Packages.azure-mgmt-cosmosdb.dist
- python313Packages.azure-mgmt-dashboard
- python313Packages.azure-mgmt-dashboard.dist
- python313Packages.azure-mgmt-databoxedge
- python313Packages.azure-mgmt-databoxedge.dist
- python313Packages.azure-mgmt-databricks
- python313Packages.azure-mgmt-databricks.dist
- python313Packages.azure-mgmt-datafactory
- python313Packages.azure-mgmt-datafactory.dist
- python313Packages.azure-mgmt-datalake-store
- python313Packages.azure-mgmt-datalake-store.dist
- python313Packages.azure-mgmt-datamigration
- python313Packages.azure-mgmt-datamigration.dist
- python313Packages.azure-mgmt-deploymentmanager
- python313Packages.azure-mgmt-deploymentmanager.dist
- python313Packages.azure-mgmt-devtestlabs
- python313Packages.azure-mgmt-devtestlabs.dist
- python313Packages.azure-mgmt-dns
- python313Packages.azure-mgmt-dns.dist
- python313Packages.azure-mgmt-eventgrid
- python313Packages.azure-mgmt-eventgrid.dist
- python313Packages.azure-mgmt-eventhub
- python313Packages.azure-mgmt-eventhub.dist
- python313Packages.azure-mgmt-extendedlocation
- python313Packages.azure-mgmt-extendedlocation.dist
- python313Packages.azure-mgmt-frontdoor
- python313Packages.azure-mgmt-frontdoor.dist
- python313Packages.azure-mgmt-hanaonazure
- python313Packages.azure-mgmt-hanaonazure.dist
- python313Packages.azure-mgmt-hdinsight
- python313Packages.azure-mgmt-hdinsight.dist
- python313Packages.azure-mgmt-hybridcompute
- python313Packages.azure-mgmt-hybridcompute.dist
- python313Packages.azure-mgmt-imagebuilder
- python313Packages.azure-mgmt-imagebuilder.dist
- python313Packages.azure-mgmt-iotcentral
- python313Packages.azure-mgmt-iotcentral.dist
- python313Packages.azure-mgmt-iothub
- python313Packages.azure-mgmt-iothub.dist
- python313Packages.azure-mgmt-iothubprovisioningservices
- python313Packages.azure-mgmt-iothubprovisioningservices.dist
- python313Packages.azure-mgmt-keyvault
- python313Packages.azure-mgmt-keyvault.dist
- python313Packages.azure-mgmt-kusto
- python313Packages.azure-mgmt-kusto.dist
- python313Packages.azure-mgmt-loganalytics
- python313Packages.azure-mgmt-loganalytics.dist
- python313Packages.azure-mgmt-logic
- python313Packages.azure-mgmt-logic.dist
- python313Packages.azure-mgmt-managedservices
- python313Packages.azure-mgmt-managedservices.dist
- python313Packages.azure-mgmt-managementgroups
- python313Packages.azure-mgmt-managementgroups.dist
- python313Packages.azure-mgmt-managementpartner
- python313Packages.azure-mgmt-managementpartner.dist
- python313Packages.azure-mgmt-maps
- python313Packages.azure-mgmt-maps.dist
- python313Packages.azure-mgmt-marketplaceordering
- python313Packages.azure-mgmt-marketplaceordering.dist
- python313Packages.azure-mgmt-media
- python313Packages.azure-mgmt-media.dist
- python313Packages.azure-mgmt-monitor
- python313Packages.azure-mgmt-monitor.dist
- python313Packages.azure-mgmt-msi
- python313Packages.azure-mgmt-msi.dist
- python313Packages.azure-mgmt-mysqlflexibleservers
- python313Packages.azure-mgmt-mysqlflexibleservers.dist
- python313Packages.azure-mgmt-netapp
- python313Packages.azure-mgmt-netapp.dist
- python313Packages.azure-mgmt-network
- python313Packages.azure-mgmt-network.dist
- python313Packages.azure-mgmt-notificationhubs
- python313Packages.azure-mgmt-notificationhubs.dist
- python313Packages.azure-mgmt-policyinsights
- python313Packages.azure-mgmt-policyinsights.dist
- python313Packages.azure-mgmt-postgresqlflexibleservers
- python313Packages.azure-mgmt-postgresqlflexibleservers.dist
- python313Packages.azure-mgmt-powerbiembedded
- python313Packages.azure-mgmt-powerbiembedded.dist
- python313Packages.azure-mgmt-privatedns
- python313Packages.azure-mgmt-privatedns.dist
- python313Packages.azure-mgmt-rdbms
- python313Packages.azure-mgmt-rdbms.dist
- python313Packages.azure-mgmt-recoveryservices
- python313Packages.azure-mgmt-recoveryservices.dist
- python313Packages.azure-mgmt-recoveryservicesbackup
- python313Packages.azure-mgmt-recoveryservicesbackup.dist
- python313Packages.azure-mgmt-redhatopenshift
- python313Packages.azure-mgmt-redhatopenshift.dist
- python313Packages.azure-mgmt-redis
- python313Packages.azure-mgmt-redis.dist
- python313Packages.azure-mgmt-relay
- python313Packages.azure-mgmt-relay.dist
- python313Packages.azure-mgmt-reservations
- python313Packages.azure-mgmt-reservations.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource-deployments
- python313Packages.azure-mgmt-resource-deployments.dist
- python313Packages.azure-mgmt-resource-deploymentscripts
- python313Packages.azure-mgmt-resource-deploymentscripts.dist
- python313Packages.azure-mgmt-resource-deploymentstacks
- python313Packages.azure-mgmt-resource-deploymentstacks.dist
- python313Packages.azure-mgmt-resource-templatespecs
- python313Packages.azure-mgmt-resource-templatespecs.dist
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-scheduler
- python313Packages.azure-mgmt-scheduler.dist
- python313Packages.azure-mgmt-search
- python313Packages.azure-mgmt-search.dist
- python313Packages.azure-mgmt-security
- python313Packages.azure-mgmt-security.dist
- python313Packages.azure-mgmt-servicebus
- python313Packages.azure-mgmt-servicebus.dist
- python313Packages.azure-mgmt-servicefabric
- python313Packages.azure-mgmt-servicefabric.dist
- python313Packages.azure-mgmt-servicefabricmanagedclusters
- python313Packages.azure-mgmt-servicefabricmanagedclusters.dist
- python313Packages.azure-mgmt-servicelinker
- python313Packages.azure-mgmt-servicelinker.dist
- python313Packages.azure-mgmt-signalr
- python313Packages.azure-mgmt-signalr.dist
- python313Packages.azure-mgmt-sql
- python313Packages.azure-mgmt-sql.dist
- python313Packages.azure-mgmt-sqlvirtualmachine
- python313Packages.azure-mgmt-sqlvirtualmachine.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python313Packages.azure-mgmt-subscription
- python313Packages.azure-mgmt-subscription.dist
- python313Packages.azure-mgmt-synapse
- python313Packages.azure-mgmt-synapse.dist
- python313Packages.azure-mgmt-trafficmanager
- python313Packages.azure-mgmt-trafficmanager.dist
- python313Packages.azure-mgmt-web
- python313Packages.azure-mgmt-web.dist
- python313Packages.azure-synapse-artifacts
- python313Packages.azure-synapse-artifacts.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python314Packages.azure-mgmt-advisor
- python314Packages.azure-mgmt-advisor.dist
- python314Packages.azure-mgmt-apimanagement
- python314Packages.azure-mgmt-apimanagement.dist
- python314Packages.azure-mgmt-appconfiguration
- python314Packages.azure-mgmt-appconfiguration.dist
- python314Packages.azure-mgmt-appcontainers
- python314Packages.azure-mgmt-appcontainers.dist
- python314Packages.azure-mgmt-applicationinsights
- python314Packages.azure-mgmt-applicationinsights.dist
- python314Packages.azure-mgmt-authorization
- python314Packages.azure-mgmt-authorization.dist
- python314Packages.azure-mgmt-automation
- python314Packages.azure-mgmt-automation.dist
- python314Packages.azure-mgmt-batch
- python314Packages.azure-mgmt-batch.dist
- python314Packages.azure-mgmt-batchai
- python314Packages.azure-mgmt-batchai.dist
- python314Packages.azure-mgmt-billing
- python314Packages.azure-mgmt-billing.dist
- python314Packages.azure-mgmt-botservice
- python314Packages.azure-mgmt-botservice.dist
- python314Packages.azure-mgmt-cdn
- python314Packages.azure-mgmt-cdn.dist
- python314Packages.azure-mgmt-cognitiveservices
- python314Packages.azure-mgmt-cognitiveservices.dist
- python314Packages.azure-mgmt-commerce
- python314Packages.azure-mgmt-commerce.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-consumption
- python314Packages.azure-mgmt-consumption.dist
- python314Packages.azure-mgmt-containerinstance
- python314Packages.azure-mgmt-containerinstance.dist
- python314Packages.azure-mgmt-containerregistry
- python314Packages.azure-mgmt-containerregistry.dist
- python314Packages.azure-mgmt-containerregistrytasks
- python314Packages.azure-mgmt-containerregistrytasks.dist
- python314Packages.azure-mgmt-containerservice
- python314Packages.azure-mgmt-containerservice.dist
- python314Packages.azure-mgmt-core
- python314Packages.azure-mgmt-core.dist
- python314Packages.azure-mgmt-cosmosdb
- python314Packages.azure-mgmt-cosmosdb.dist
- python314Packages.azure-mgmt-dashboard
- python314Packages.azure-mgmt-dashboard.dist
- python314Packages.azure-mgmt-databoxedge
- python314Packages.azure-mgmt-databoxedge.dist
- python314Packages.azure-mgmt-databricks
- python314Packages.azure-mgmt-databricks.dist
- python314Packages.azure-mgmt-datafactory
- python314Packages.azure-mgmt-datafactory.dist
- python314Packages.azure-mgmt-datalake-store
- python314Packages.azure-mgmt-datalake-store.dist
- python314Packages.azure-mgmt-datamigration
- python314Packages.azure-mgmt-datamigration.dist
- python314Packages.azure-mgmt-deploymentmanager
- python314Packages.azure-mgmt-deploymentmanager.dist
- python314Packages.azure-mgmt-devtestlabs
- python314Packages.azure-mgmt-devtestlabs.dist
- python314Packages.azure-mgmt-dns
- python314Packages.azure-mgmt-dns.dist
- python314Packages.azure-mgmt-eventgrid
- python314Packages.azure-mgmt-eventgrid.dist
- python314Packages.azure-mgmt-eventhub
- python314Packages.azure-mgmt-eventhub.dist
- python314Packages.azure-mgmt-extendedlocation
- python314Packages.azure-mgmt-extendedlocation.dist
- python314Packages.azure-mgmt-frontdoor
- python314Packages.azure-mgmt-frontdoor.dist
- python314Packages.azure-mgmt-hanaonazure
- python314Packages.azure-mgmt-hanaonazure.dist
- python314Packages.azure-mgmt-hdinsight
- python314Packages.azure-mgmt-hdinsight.dist
- python314Packages.azure-mgmt-hybridcompute
- python314Packages.azure-mgmt-hybridcompute.dist
- python314Packages.azure-mgmt-imagebuilder
- python314Packages.azure-mgmt-imagebuilder.dist
- python314Packages.azure-mgmt-iotcentral
- python314Packages.azure-mgmt-iotcentral.dist
- python314Packages.azure-mgmt-iothub
- python314Packages.azure-mgmt-iothub.dist
- python314Packages.azure-mgmt-iothubprovisioningservices
- python314Packages.azure-mgmt-iothubprovisioningservices.dist
- python314Packages.azure-mgmt-keyvault
- python314Packages.azure-mgmt-keyvault.dist
- python314Packages.azure-mgmt-kusto
- python314Packages.azure-mgmt-kusto.dist
- python314Packages.azure-mgmt-loganalytics
- python314Packages.azure-mgmt-loganalytics.dist
- python314Packages.azure-mgmt-logic
- python314Packages.azure-mgmt-logic.dist
- python314Packages.azure-mgmt-managedservices
- python314Packages.azure-mgmt-managedservices.dist
- python314Packages.azure-mgmt-managementgroups
- python314Packages.azure-mgmt-managementgroups.dist
- python314Packages.azure-mgmt-managementpartner
- python314Packages.azure-mgmt-managementpartner.dist
- python314Packages.azure-mgmt-maps
- python314Packages.azure-mgmt-maps.dist
- python314Packages.azure-mgmt-marketplaceordering
- python314Packages.azure-mgmt-marketplaceordering.dist
- python314Packages.azure-mgmt-media
- python314Packages.azure-mgmt-media.dist
- python314Packages.azure-mgmt-monitor
- python314Packages.azure-mgmt-monitor.dist
- python314Packages.azure-mgmt-msi
- python314Packages.azure-mgmt-msi.dist
- python314Packages.azure-mgmt-mysqlflexibleservers
- python314Packages.azure-mgmt-mysqlflexibleservers.dist
- python314Packages.azure-mgmt-netapp
- python314Packages.azure-mgmt-netapp.dist
- python314Packages.azure-mgmt-network
- python314Packages.azure-mgmt-network.dist
- python314Packages.azure-mgmt-notificationhubs
- python314Packages.azure-mgmt-notificationhubs.dist
- python314Packages.azure-mgmt-policyinsights
- python314Packages.azure-mgmt-policyinsights.dist
- python314Packages.azure-mgmt-postgresqlflexibleservers
- python314Packages.azure-mgmt-postgresqlflexibleservers.dist
- python314Packages.azure-mgmt-powerbiembedded
- python314Packages.azure-mgmt-powerbiembedded.dist
- python314Packages.azure-mgmt-privatedns
- python314Packages.azure-mgmt-privatedns.dist
- python314Packages.azure-mgmt-rdbms
- python314Packages.azure-mgmt-rdbms.dist
- python314Packages.azure-mgmt-recoveryservices
- python314Packages.azure-mgmt-recoveryservices.dist
- python314Packages.azure-mgmt-recoveryservicesbackup
- python314Packages.azure-mgmt-recoveryservicesbackup.dist
- python314Packages.azure-mgmt-redhatopenshift
- python314Packages.azure-mgmt-redhatopenshift.dist
- python314Packages.azure-mgmt-redis
- python314Packages.azure-mgmt-redis.dist
- python314Packages.azure-mgmt-relay
- python314Packages.azure-mgmt-relay.dist
- python314Packages.azure-mgmt-reservations
- python314Packages.azure-mgmt-reservations.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource-deployments
- python314Packages.azure-mgmt-resource-deployments.dist
- python314Packages.azure-mgmt-resource-deploymentscripts
- python314Packages.azure-mgmt-resource-deploymentscripts.dist
- python314Packages.azure-mgmt-resource-deploymentstacks
- python314Packages.azure-mgmt-resource-deploymentstacks.dist
- python314Packages.azure-mgmt-resource-templatespecs
- python314Packages.azure-mgmt-resource-templatespecs.dist
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-scheduler
- python314Packages.azure-mgmt-scheduler.dist
- python314Packages.azure-mgmt-search
- python314Packages.azure-mgmt-search.dist
- python314Packages.azure-mgmt-security
- python314Packages.azure-mgmt-security.dist
- python314Packages.azure-mgmt-servicebus
- python314Packages.azure-mgmt-servicebus.dist
- python314Packages.azure-mgmt-servicefabric
- python314Packages.azure-mgmt-servicefabric.dist
- python314Packages.azure-mgmt-servicefabricmanagedclusters
- python314Packages.azure-mgmt-servicefabricmanagedclusters.dist
- python314Packages.azure-mgmt-servicelinker
- python314Packages.azure-mgmt-servicelinker.dist
- python314Packages.azure-mgmt-signalr
- python314Packages.azure-mgmt-signalr.dist
- python314Packages.azure-mgmt-sql
- python314Packages.azure-mgmt-sql.dist
- python314Packages.azure-mgmt-sqlvirtualmachine
- python314Packages.azure-mgmt-sqlvirtualmachine.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-subscription
- python314Packages.azure-mgmt-subscription.dist
- python314Packages.azure-mgmt-synapse
- python314Packages.azure-mgmt-synapse.dist
- python314Packages.azure-mgmt-trafficmanager
- python314Packages.azure-mgmt-trafficmanager.dist
- python314Packages.azure-mgmt-web
- python314Packages.azure-mgmt-web.dist
- python314Packages.azure-synapse-artifacts
- python314Packages.azure-synapse-artifacts.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `aarch64-darwin`

azure-cli-extensions.cloud-service
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>

azure-cli-extensions.connectedk8s
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for connectedk8s-1.11.0-py2.py3-none-any.whl
  - kubernetes==24.2.0 not satisfied by version 35.0.0
  - pycryptodome==3.20.0 not satisfied by version 3.23.0
  - azure-mgmt-hybridcompute==7.0.0 not satisfied by version 9.1.0b2
  - oras==0.2.25 not satisfied by version 0.2.42
  - kubernetes==24.2.0 not satisfied by version 35.0.0
  - pycryptodome==3.20.0 not satisfied by version 3.23.0
  - azure-mgmt-hybridcompute==7.0.0 not satisfied by version 9.1.0b2
  - oras==0.2.25 not satisfied by version 0.2.42</pre>

barman
<pre>tests/test_cloud.py: 10 warnings
  /nix/build/nix-2749-1726400112/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /nix/build/nix-2749-1726400112/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /nix/build/nix-2749-1726400112/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fs.py::TestUnixLocalCommand::test_get_path_device_number - barman.exceptions.FsOperationFailed: Failed to get file mode for /nix/build...
=== 1 failed, 3008 passed, 1 skipped, 14 deselected, 126 warnings in 54.40s ====</pre>
